import Byte
import Cardinal
import Geometry
import ISO
import ISO_14496_22
import ISO_32000_2
import ISO_32000_2_Character_sets_and_encodings
import ISO_32000_2_Syntax
import ISO_32000_2_Terms_and_definitions
import ISO_32000_2_Text
import Testing

@Suite
struct `ISO.32000.2.Font.UnitsPerEm Tests` {

    typealias Font = ISO.`32000`.`2`.Font
    typealias ParsingError = ISO.`14496`.`22`.FontFile.ParsingError

    static func lato(_ change: (inout [Byte], (String) throws -> Int) throws -> Void) throws -> [Byte] {
        var bytes = try `ISO.32000.2.Writer Tests`.latoRegular()
        let original = bytes
        try change(&bytes) { tag in
            try #require(
                stride(from: 12, to: 12 + 16 * Int(original[5].bitPattern), by: 16).first {
                    original[$0..<$0 + 4].elementsEqual(tag.utf8.map(Byte.init(bitPattern:)))
                }
            )
        }
        return bytes
    }

    static func offset(_ entry: Int, in bytes: [Byte]) -> Int {
        bytes[entry + 8..<entry + 12].reduce(0) { $0 << 8 | Int($1.bitPattern) }
    }

    static let withoutUnits: ParsingError = .invalidData("The em of the font has no units")

    @Test
    func `An em has at least one unit`() {
        #expect(Font.UnitsPerEm(0) == nil)
        #expect(Font.UnitsPerEm(1)?.count == 1)
        #expect(Font.UnitsPerEm(1000) == .thousand)
    }

    @Test
    func `A font file whose em has no units is refused`() throws {
        let bytes = try Self.lato { bytes, entry in
            let head = Self.offset(try entry("head"), in: bytes)
            bytes[head + 18] = Byte(bitPattern: 0)
            bytes[head + 19] = Byte(bitPattern: 0)
        }
        #expect(throws: Self.withoutUnits) { try Font.Embedded(data: bytes) }
        #expect(throws: Font.DataError.parsing(Self.withoutUnits)) {
            try Font(data: bytes, resourceName: .f1)
        }
        let file = try ISO.`14496`.`22`.FontFile(data: bytes)
        #expect(throws: Self.withoutUnits) {
            try ISO.`32000`.`2`.Text.FontDescriptors.Descriptor(fontFile: file, fontName: .f1)
        }
    }

    @Test
    func `A descriptor states the measures of the file in thousandths of the em`() throws {
        let embedded = try Font.Embedded(data: `ISO.32000.2.Writer Tests`.latoRegular())
        let head = embedded.fontFile.head
        #expect(embedded.metrics.unitsPerEm.count == 2000)
        let descriptor = embedded.descriptor(fontName: .f1)
        #expect(descriptor.fontBBox.llx == Int(head.xMin) / 2)
        #expect(descriptor.fontBBox.lly == Int(head.yMin) / 2)
        #expect(descriptor.fontBBox.urx == Int(head.xMax) / 2)
        #expect(descriptor.fontBBox.ury == Int(head.yMax) / 2)
        #expect(descriptor.ascent.underlying == Int(embedded.fontFile.hhea.ascender) / 2)
        #expect(descriptor.descent.underlying == Int(embedded.fontFile.hhea.descender) / 2)
        #expect(descriptor.xHeight.underlying == descriptor.ascent.underlying * 2 / 3)
        #expect(descriptor.missingWidth.underlying == Int(embedded.fontFile.hmtx.advanceWidth(for: 0)) / 2)
        #expect(descriptor.flags == [.nonsymbolic])
        #expect(try descriptor == .init(fontFile: embedded.fontFile, fontName: .f1))
    }

    @Test
    func `A font file of fixed pitch makes a monospaced font`() throws {
        let bytes = try Self.lato { bytes, entry in
            let post = Self.offset(try entry("post"), in: bytes)
            bytes[post + 15] = Byte(bitPattern: 1)
        }
        let font = try Font(data: bytes, resourceName: .f1, weight: .bold)
        #expect(font.isMonospaced)
        #expect(font.weight == .bold)
        #expect(font.embeddedSource?.descriptor(fontName: .f1).flags == [.fixedPitch, .nonsymbolic])
    }

    @Test
    func `A font file without outlines cannot be made smaller`() throws {
        let bytes = try Self.lato { bytes, entry in
            bytes[try entry("glyf")] = Byte(bitPattern: 0x58)
        }
        let embedded = try Font.Embedded(data: bytes)
        #expect(throws: Font.Embedded.SubsettingError.self) { try embedded.subsetted(for: ["A"]) }
    }

    @Test
    func `A smaller font keeps the em and the widths`() throws {
        let embedded = try Font.Embedded(data: `ISO.32000.2.Writer Tests`.latoRegular())
        let smaller = try embedded.subsetted(for: ["A"])
        #expect(smaller.data.count < embedded.data.count)
        #expect(smaller.metrics.unitsPerEm == embedded.metrics.unitsPerEm)
    }

    @Test
    func `The widest glyphs add up without a loss`() throws {
        let metrics = Font.Metrics(
            widths: [65: .max],
            defaultWidth: .max,
            ascender: 0,
            descender: 0,
            capHeight: 0,
            xHeight: 0
        )
        let bytes = [Byte](repeating: Byte(bitPattern: 65), count: 1000)
        #expect(metrics.width(of: bytes).underlying == 65_535_000)
        #expect(try metrics.width(of: String(repeating: "A", count: 1000)).underlying == 65_535_000)
        #expect(try metrics.glyphWidth(for: "A").underlying == 65_535)
        #expect(metrics.missingWidth == 65_535)
    }

    @Test
    func `A width in an em of another size scales by that em`() throws {
        let em = try #require(Font.UnitsPerEm(2000))
        let size = ISO.`32000`.`2`.UserSpace.Size<1>(.init(10))
        #expect(ISO.`32000`.`2`.FontDesign.Width(500).scaled(by: size, unitsPerEm: em) == .quantized(2.5))
        #expect(ISO.`32000`.`2`.FontDesign.Height(500).scaled(by: size, unitsPerEm: em) == .quantized(2.5))
    }

    @Test
    func `A text with a character the font lacks has no glyph codes`() throws {
        let embedded = try Font.Embedded(data: `ISO.32000.2.Writer Tests`.latoRegular())
        let error = #expect(throws: ISO.`32000`.`2`.Unencodable.self) {
            try embedded.glyphCodes(of: "A\u{4E00}B\u{4E01}\u{4E00}")
        }
        #expect(error?.scalars == ["\u{4E00}", "\u{4E01}"])
        let glyph = try #require(embedded.glyph(of: "A"))
        #expect(
            try embedded.glyphCodes(of: "A")
                == [Byte(bitPattern: UInt8(glyph >> 8)), Byte(bitPattern: UInt8(glyph & 0xFF))]
        )
    }

    @Test
    func `A slanted font file states so in its flags`() throws {
        let bytes = try Self.lato { bytes, entry in
            let post = Self.offset(try entry("post"), in: bytes)
            bytes[post + 5] = Byte(bitPattern: 12)
        }
        let descriptor = try Font.Embedded(data: bytes).descriptor(fontName: .f1)
        #expect(descriptor.italicAngle == 12)
        #expect(descriptor.flags == [.italic, .nonsymbolic])
        #expect(descriptor.flags.integer == 1 << 5 | 1 << 6)
    }

    static func renamed(_ separator: UInt8) throws -> [Byte] {
        var bytes = try `ISO.32000.2.Writer Tests`.latoRegular()
        let name = "Lato-Regular".utf8.map(Byte.init(bitPattern:))
        let wide = name.flatMap { [Byte(bitPattern: 0), $0] }
        for start in bytes.indices.dropLast(wide.count) {
            if bytes[start..<start + name.count].elementsEqual(name) { bytes[start + 4] = Byte(bitPattern: separator) }
            if bytes[start..<start + wide.count].elementsEqual(wide) { bytes[start + 9] = Byte(bitPattern: separator) }
        }
        return bytes
    }

    @Test
    func `A space in the PostScript name becomes an underscore`() throws {
        let font = try Font(data: Self.renamed(0x20), resourceName: .f1, style: .italic)
        #expect(font.baseFontName.rawValue == "Lato_Regular")
        #expect(font.style == .italic)
    }

    @Test
    func `A PostScript name with a line break makes no font`() throws {
        let bytes = try Self.renamed(0x0A)
        #expect(throws: Font.DataError.name(.containsWhitespace)) { try Font(data: bytes, resourceName: .f1) }
    }
}
