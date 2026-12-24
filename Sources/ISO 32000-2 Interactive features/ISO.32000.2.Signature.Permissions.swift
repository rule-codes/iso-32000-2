import Byte
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions
public import Ordinal

extension ISO.`32000`.`2`.Signature {

    public struct Permissions: Sendable, Hashable {

        public var docMDP: Int?

        public var ur3: Int?

        public init(
            docMDP: Ordinal? = nil,
            ur3: Ordinal? = nil
        ) {
            self.docMDP = docMDP.map { Int(bitPattern: $0) }
            self.ur3 = ur3.map { Int(bitPattern: $0) }
        }
    }
}
