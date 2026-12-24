import IETF_RFC_3986
public import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Form {

    public struct ImportData: Sendable, Hashable {

        public var file: ISO.`32000`.`2`.File.Specification

        public init(file: ISO.`32000`.`2`.File.Specification) {
            self.file = file
        }
    }
}
