import Byte
import ISO
import ISO_32000_2
import ISO_32000_2_Graphics
import ISO_32000_2_Syntax
import Testing

@Suite
struct `ISO.32000.2.Image.Parse Tests` {

    typealias Image = ISO.`32000`.`2`.Image

    static func image(_ bytes: [UInt8]) throws(Image.Parse.Error) -> Image {
        try Image(jpeg: bytes.map(Byte.init(bitPattern:)))
    }

    static func frame(_ marker: UInt8, components: UInt8) -> [UInt8] {
        [0xFF, marker, 0x00, 0x0B, 0x08, 0x01, 0x02, 0x03, 0x04, components]
    }

    @Test(arguments: [
        (UInt8(0xC0), UInt8(1), Image.Color.Space.deviceGray),
        (0xC2, 3, .deviceRGB),
        (0xC0, 4, .deviceCMYK),
    ])
    func `A frame header states the size and the colour space`(
        marker: UInt8,
        components: UInt8,
        space: Image.Color.Space
    ) throws {
        let image = try Self.image([0xFF, 0xD8] + Self.frame(marker, components: components))
        #expect(image.pixelHeight == 0x0102)
        #expect(image.pixelWidth == 0x0304)
        #expect(image.colorSpace == space)
        #expect(image.bitsPerComponent == 8)
        #expect(image.filter == .dctDecode)
    }

    @Test
    func `Segments, restart markers and stuffed bytes before the frame are passed over`() throws {
        let hidden = Self.frame(0xC0, components: 1)
        let segment = [0xFF, 0xE0, 0x00, UInt8(hidden.count + 2)] + hidden
        let loose: [UInt8] = [0xFF, 0x00, 0xFF, 0x01, 0xFF, 0xD0, 0xFF, 0xD9, 0xFF, 0xFF, 0x12]
        let image = try Self.image([0xFF, 0xD8] + segment + loose + Self.frame(0xC2, components: 3))
        #expect(image.colorSpace == .deviceRGB)
    }

    @Test(arguments: [[], [0xFF], [0x00, 0xD8], [0xFF, 0x00]] as [[UInt8]])
    func `Bytes that do not start an image are refused`(_ bytes: [UInt8]) {
        #expect(throws: Image.Parse.Error.invalidHeader) { try Self.image(bytes) }
    }

    @Test
    func `A header cut off at any byte is refused`() {
        let whole = [0xFF, 0xD8] + Self.frame(0xC0, components: 3)
        for count in 4..<whole.count {
            #expect(throws: Image.Parse.Error.truncatedData) { try Self.image(Array(whole[..<count])) }
        }
        #expect(throws: Image.Parse.Error.truncatedData) { try Self.image([0xFF, 0xD8, 0xFF, 0xE0, 0x00]) }
    }

    @Test(
        arguments: [
            [0xFF, 0xD8], [0xFF, 0xD8, 0xFF], [0xFF, 0xD8, 0x00, 0x00],
            [0xFF, 0xD8, 0xFF, 0xE0, 0xFF, 0xFF, 0x00], [0xFF, 0xD8, 0xFF, 0xE0, 0x00, 0x00],
        ] as [[UInt8]]
    )
    func `An image without a frame is refused, also when a segment is longer than the data`(_ bytes: [UInt8]) {
        #expect(throws: Image.Parse.Error.missingMarker) { try Self.image(bytes) }
    }

    @Test
    func `A frame of two components has no colour space`() {
        #expect(throws: Image.Parse.Error.unsupportedColorSpace(components: 2)) {
            try Self.image([0xFF, 0xD8] + Self.frame(0xC0, components: 2))
        }
    }

    @Test
    func `Each image has its own resource name, made of its identity`() throws {
        let first = try Self.image([0xFF, 0xD8] + Self.frame(0xC0, components: 1))
        let second = try Self.image([0xFF, 0xD8] + Self.frame(0xC0, components: 1))
        #expect(first.resourceName.rawValue == "Im\(first.id)")
        #expect(first.resourceName != second.resourceName)
        #expect(first != second)
    }
}
