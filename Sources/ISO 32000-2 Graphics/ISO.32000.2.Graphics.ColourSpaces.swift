public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Graphics {

    public enum ColourSpaces {}

}

extension ISO.`32000`.`2`.Color {

    public static let black = Self.gray(0)

    public static let white = Self.gray(1)

    public static let red = Self.rgb(r: 1, g: 0, b: 0)

    public static let green = Self.rgb(r: 0, g: 1, b: 0)

    public static let blue = Self.rgb(r: 0, g: 0, b: 1)

    public static let cyan = Self.rgb(r: 0, g: 1, b: 1)

    public static let magenta = Self.rgb(r: 1, g: 0, b: 1)

    public static let yellow = Self.rgb(r: 1, g: 1, b: 0)

    public static let darkGray = Self.gray(0.25)

    public static let gray50 = Self.gray(0.5)

    public static let lightGray = Self.gray(0.75)
}

extension ISO.`32000`.`2`.Color {

    public init?(hex: String) {
        var hexString = hex
        if hexString.hasPrefix("#") {
            hexString.removeFirst()
        }

        let scanner = hexString.utf8
        guard scanner.count == 3 || scanner.count == 6 else { return nil }
        var value: UInt32 = 0

        for byte in scanner {
            let digit: UInt8
            switch byte {
            case 0x30...0x39: digit = byte & 0x0F
            case 0x41...0x46, 0x61...0x66: digit = (byte & 0x0F) + 9
            default: return nil
            }
            value = value << 4 | UInt32(digit)
        }

        if scanner.count == 3 {
            let r = Double((value >> 8) & 0xF) / 15.0
            let g = Double((value >> 4) & 0xF) / 15.0
            let b = Double(value & 0xF) / 15.0
            self = .rgb(r: r, g: g, b: b)
        } else {
            let r = Double((value >> 16) & 0xFF) / 255.0
            let g = Double((value >> 8) & 0xFF) / 255.0
            let b = Double(value & 0xFF) / 255.0
            self = .rgb(r: r, g: g, b: b)
        }
    }
}

extension ISO.`32000`.`2`.Color {

    public var colorSpaceName: String {
        switch self {
        case .gray:
            return "DeviceGray"

        case .rgb:
            return "DeviceRGB"

        case .cmyk:
            return "DeviceCMYK"
        }
    }

    public var componentCount: Int {
        switch self {
        case .gray:
            return 1

        case .rgb:
            return 3

        case .cmyk:
            return 4
        }
    }

    public var components: [Double] {
        switch self {
        case .gray(let g):
            return [g]

        case .rgb(let r, let g, let b):
            return [r, g, b]

        case .cmyk(let c, let m, let y, let k):
            return [c, m, y, k]
        }
    }
}

extension ISO.`32000`.`2`.Color {

    /// ISO 32000-1, 10.3.2 and 10.3.3: the weights of the NTSC standard; the black of CMYK counts whole.
    public var toGray: Self {
        switch self {
        case .gray:
            return self

        case .rgb(let r, let g, let b):
            return .gray(0.3 * r + 0.59 * g + 0.11 * b)

        case .cmyk(let c, let m, let y, let k):
            return .gray(1 - min(1, 0.3 * c + 0.59 * m + 0.11 * y + k))
        }
    }

    /// ISO 32000-1, 10.3.2 and 10.3.5: the black of CMYK is added to each of the other components.
    public var toRGB: Self {
        switch self {
        case .gray(let g):
            return .rgb(r: g, g: g, b: g)

        case .rgb:
            return self

        case .cmyk(let c, let m, let y, let k):
            return .rgb(r: 1 - min(1, c + k), g: 1 - min(1, m + k), b: 1 - min(1, y + k))
        }
    }
}
