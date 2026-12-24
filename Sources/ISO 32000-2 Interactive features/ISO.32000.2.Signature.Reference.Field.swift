import Byte
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Signature.Reference {

    public struct Field: Sendable, Hashable {

        public var action: Action

        public var fields: [String]?

        public var version: Version

        public init(
            action: Action,
            fields: [String]? = nil,
            version: Version = .v1_2
        ) {
            self.action = action
            self.fields = fields
            self.version = version
        }
    }
}
