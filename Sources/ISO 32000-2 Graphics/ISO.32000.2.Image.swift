internal import Binary
public import Byte
public import Cardinal
public import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions
import Synchronization

extension ISO.`32000`.`2` {

    public struct Image: Sendable, Hashable {

        public let pixelWidth: Int

        public let pixelHeight: Int

        public let colorSpace: Color.Space

        public let bitsPerComponent: Int

        public let filter: Filter

        public let data: [Byte]

        public let softMask: [Byte]?

        public let id: UInt64

        public init(
            pixelWidth: Cardinal,
            pixelHeight: Cardinal,
            colorSpace: Color.Space,
            bitsPerComponent: Cardinal,
            filter: Filter,
            data: [Byte],
            softMask: [Byte]? = nil
        ) {
            self.pixelWidth = Int(clamping: pixelWidth)
            self.pixelHeight = Int(clamping: pixelHeight)
            self.colorSpace = colorSpace
            self.bitsPerComponent = Int(clamping: bitsPerComponent)
            self.filter = filter
            self.data = data
            self.softMask = softMask
            self.id = Self.nextID()
        }
    }
}

extension ISO.`32000`.`2`.Image {

    // SAFETY: every synchronous `Image` initializer takes the next identity from this one counter, on any
    // thread; a relaxed atomic increment keeps identities unique without an actor or a lock.
    private static let idCounter = Atomic<UInt64>(0)

    private static func nextID() -> UInt64 {
        idCounter.wrappingAdd(1, ordering: .relaxed).newValue
    }
}

extension ISO.`32000`.`2`.Image {

    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.id == rhs.id
    }

    public func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}

extension ISO.`32000`.`2`.Image {

    public init(jpeg jpegData: [Byte]) throws(Parse.Error) {

        guard jpegData.count >= 2,
            jpegData[0] == Byte(bitPattern: 0xFF),
            jpegData[1] == Byte(bitPattern: 0xD8)
        else {
            throw .invalidHeader
        }

        let (width, height, components) = try Self.parseJPEGHeader(jpegData)

        self.pixelWidth = width
        self.pixelHeight = height
        self.bitsPerComponent = 8
        self.filter = .dctDecode
        self.data = jpegData
        self.softMask = nil
        self.id = Self.nextID()

        switch components {
        case 1:
            self.colorSpace = .deviceGray

        case 3:
            self.colorSpace = .deviceRGB

        case 4:
            self.colorSpace = .deviceCMYK

        default:
            throw .unsupportedColorSpace(components: components)
        }
    }

    private static func twoBytes(_ bytes: inout ArraySlice<Byte>) -> UInt16? {
        guard let high = bytes.popFirst(), let low = bytes.popFirst() else { return nil }
        return UInt16(UInt8(bitPattern: high)) << 8 | UInt16(UInt8(bitPattern: low))
    }

    private static func parseJPEGHeader(
        _ data: [Byte]
    ) throws(Parse.Error) -> (width: Int, height: Int, components: Int) {
        var rest = data.dropFirst(2)

        while let first = rest.popFirst() {
            guard first == Byte(bitPattern: 0xFF) else { continue }
            guard let next = rest.popFirst() else { break }
            let marker = UInt8(bitPattern: next)

            switch marker {
            case 0x00, 0x01, 0xD0...0xD9, 0xFF:
                continue

            case 0xC0, 0xC2:
                var frame = rest.dropFirst(3)
                guard
                    let height = twoBytes(&frame),
                    let width = twoBytes(&frame),
                    let components = frame.popFirst()
                else {
                    throw .truncatedData
                }
                return (Int(width), Int(height), Int(UInt8(bitPattern: components)))

            default:
                var segment = rest
                guard let length = twoBytes(&segment) else { throw .truncatedData }
                rest = rest.dropFirst(Int(length))
            }
        }

        throw .missingMarker
    }
}

extension ISO.`32000`.`2`.Image {

    public var resourceName: ISO.`32000`.`2`.COS.Name { .image(id) }
}
