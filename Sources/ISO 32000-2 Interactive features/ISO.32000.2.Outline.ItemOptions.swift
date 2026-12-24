import Geometry
import IEC
import IEC_61966
import IEC_61966_2_1
import ISO_32000_2_Graphics
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Outline {

    public struct ItemOptions: OptionSet, Sendable, Hashable {
        public let rawValue: Int

        public init(rawValue: Int) {
            self.rawValue = rawValue
        }
    }
}

extension ISO.`32000`.`2`.Outline.ItemOptions {

    public static let italic = ISO.`32000`.`2`.Outline.ItemOptions(rawValue: 1 << 0)

    public static let bold = ISO.`32000`.`2`.Outline.ItemOptions(rawValue: 1 << 1)
}

extension ISO.`32000`.`2`.Outline.ItemOptions {

    public var integer: Int64 { Int64(rawValue) }
}
