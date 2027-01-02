import Byte
import ISO
import ISO_32000_2_Character_sets_and_encodings
import ISO_32000_2_Terms_and_definitions
import ISO_32000_2_Test_Support
import Testing

private struct Stored:
    ISO.`32000`.`2`.MacRomanEncoding.Code.RawRepresentable,
    ISO.`32000`.`2`.PDFDocEncoding.Code.RawRepresentable,
    ISO.`32000`.`2`.StandardEncoding.Code.RawRepresentable,
    ISO.`32000`.`2`.SymbolEncoding.Code.RawRepresentable,
    ISO.`32000`.`2`.WinAnsiEncoding.Code.RawRepresentable,
    ISO.`32000`.`2`.ZapfDingbatsEncoding.Code.RawRepresentable
{
    typealias Error = Never

    let rawValue: [Byte]

    init(rawValue: [Byte]) {
        self.rawValue = rawValue
    }

    init<Bytes: Swift::Collection>(macRoman bytes: Bytes, in context: Void) where Bytes.Element == Byte {
        self.rawValue = Array(bytes)
    }

    init<Bytes: Swift::Collection>(pdfDoc bytes: Bytes, in context: Void) where Bytes.Element == Byte {
        self.rawValue = Array(bytes)
    }

    init<Bytes: Swift::Collection>(standard bytes: Bytes, in context: Void) where Bytes.Element == Byte {
        self.rawValue = Array(bytes)
    }

    init<Bytes: Swift::Collection>(symbol bytes: Bytes, in context: Void) where Bytes.Element == Byte {
        self.rawValue = Array(bytes)
    }

    init<Bytes: Swift::Collection>(winAnsi bytes: Bytes, in context: Void) where Bytes.Element == Byte {
        self.rawValue = Array(bytes)
    }

    init<Bytes: Swift::Collection>(zapfDingbats bytes: Bytes, in context: Void) where Bytes.Element == Byte {
        self.rawValue = Array(bytes)
    }

    static func serialize<Buffer: RangeReplaceableCollection>(macRoman value: Self, into buffer: inout Buffer)
    where Buffer.Element == Byte { buffer.append(contentsOf: value.rawValue) }

    static func serialize<Buffer: RangeReplaceableCollection>(pdfDoc value: Self, into buffer: inout Buffer)
    where Buffer.Element == Byte { buffer.append(contentsOf: value.rawValue) }

    static func serialize<Buffer: RangeReplaceableCollection>(standard value: Self, into buffer: inout Buffer)
    where Buffer.Element == Byte { buffer.append(contentsOf: value.rawValue) }

    static func serialize<Buffer: RangeReplaceableCollection>(symbol value: Self, into buffer: inout Buffer)
    where Buffer.Element == Byte { buffer.append(contentsOf: value.rawValue) }

    static func serialize<Buffer: RangeReplaceableCollection>(winAnsi value: Self, into buffer: inout Buffer)
    where Buffer.Element == Byte { buffer.append(contentsOf: value.rawValue) }

    static func serialize<Buffer: RangeReplaceableCollection>(zapfDingbats value: Self, into buffer: inout Buffer)
    where Buffer.Element == Byte { buffer.append(contentsOf: value.rawValue) }
}

@Suite
struct `ISO.32000.2.Laws Tests` {

    @Test(arguments: 0...255 as ClosedRange<UInt8>)
    func `a byte that decodes encodes to a byte that decodes the same`(value: UInt8) {
        let byte = Byte(bitPattern: value)

        #expect(ISO.`32000`.`2`.Laws.roundtrip(ISO.`32000`.`2`.MacRomanEncoding.self, byte))
        #expect(ISO.`32000`.`2`.Laws.roundtrip(ISO.`32000`.`2`.PDFDocEncoding.self, byte))
        #expect(ISO.`32000`.`2`.Laws.roundtrip(ISO.`32000`.`2`.StandardEncoding.self, byte))
        #expect(ISO.`32000`.`2`.Laws.roundtrip(ISO.`32000`.`2`.SymbolEncoding.self, byte))
        #expect(ISO.`32000`.`2`.Laws.roundtrip(ISO.`32000`.`2`.WinAnsiEncoding.self, byte))
        #expect(ISO.`32000`.`2`.Laws.roundtrip(ISO.`32000`.`2`.ZapfDingbatsEncoding.self, byte))
    }

    @Test
    func `a value of the MacRoman encoding reads back from its bytes and its raw value`() {
        let value = Stored(rawValue: [Byte(bitPattern: 0x41)])

        #expect(ISO.`32000`.`2`.MacRomanEncoding.Code.Laws.serialize(value))
        #expect(ISO.`32000`.`2`.MacRomanEncoding.Code.Laws.raw(value))
    }

    @Test
    func `a value of the PDFDoc encoding reads back from its bytes and its raw value`() {
        let value = Stored(rawValue: [Byte(bitPattern: 0x41)])

        #expect(ISO.`32000`.`2`.PDFDocEncoding.Code.Laws.serialize(value))
        #expect(ISO.`32000`.`2`.PDFDocEncoding.Code.Laws.raw(value))
    }

    @Test
    func `a value of the Standard encoding reads back from its bytes and its raw value`() {
        let value = Stored(rawValue: [Byte(bitPattern: 0x41)])

        #expect(ISO.`32000`.`2`.StandardEncoding.Code.Laws.serialize(value))
        #expect(ISO.`32000`.`2`.StandardEncoding.Code.Laws.raw(value))
    }

    @Test
    func `a value of the Symbol encoding reads back from its bytes and its raw value`() {
        let value = Stored(rawValue: [Byte(bitPattern: 0x41)])

        #expect(ISO.`32000`.`2`.SymbolEncoding.Code.Laws.serialize(value))
        #expect(ISO.`32000`.`2`.SymbolEncoding.Code.Laws.raw(value))
    }

    @Test
    func `a value of the WinAnsi encoding reads back from its bytes and its raw value`() {
        let value = Stored(rawValue: [Byte(bitPattern: 0x41)])

        #expect(ISO.`32000`.`2`.WinAnsiEncoding.Code.Laws.serialize(value))
        #expect(ISO.`32000`.`2`.WinAnsiEncoding.Code.Laws.raw(value))
    }

    @Test
    func `a value of the ZapfDingbats encoding reads back from its bytes and its raw value`() {
        let value = Stored(rawValue: [Byte(bitPattern: 0x41)])

        #expect(ISO.`32000`.`2`.ZapfDingbatsEncoding.Code.Laws.serialize(value))
        #expect(ISO.`32000`.`2`.ZapfDingbatsEncoding.Code.Laws.raw(value))
    }
}
