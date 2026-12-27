public import Cardinal
import ISO_14496_22
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Font {

    public struct UnitsPerEm: Sendable, Hashable {

        public let count: Int

        public init?(_ count: Cardinal) {
            let units = Int(clamping: count)
            guard units > 0 else { return nil }
            self.count = units
        }
    }
}

extension ISO.`32000`.`2`.Font.UnitsPerEm {

    private init() {
        self.count = 1000
    }

    init(_ fontFile: ISO.`14496`.`22`.FontFile) throws(ISO.`14496`.`22`.FontFile.ParsingError) {
        guard let units = Self(Cardinal(fontFile.head.unitsPerEm)) else {
            throw .invalidData("The em of the font has no units")
        }
        self = units
    }

    public static let thousand = Self()
}
