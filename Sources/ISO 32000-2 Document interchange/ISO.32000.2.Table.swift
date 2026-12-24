public import Binary
import Byte
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions
import Standard_Library_Extensions

extension ISO.`32000`.`2` {

    public struct Table: Sendable, Hashable {

        public var summary: String?

        public init(summary: String? = nil) {
            self.summary = summary
        }
    }
}

extension ISO.`32000`.`2`.Table: Binary.Serializable {
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ table: Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        var dict: ISO.`32000`.`2`.COS.Dictionary = [
            .s: .name(.table)
        ]
        if let summary = table.summary {
            dict[.summary] = .string(ISO.`32000`.`2`.COS.StringValue(summary))
        }
        ISO.`32000`.`2`.COS.Dictionary.serialize(dict, into: &buffer)
    }
}
