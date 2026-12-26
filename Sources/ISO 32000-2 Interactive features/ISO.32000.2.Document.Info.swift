public import ISO
public import ISO_32000_2
public import ISO_32000_2_Syntax
import ISO_32000_2_Terms_and_definitions
import Product_Macro

extension ISO.`32000`.`2`.Document {

    @Memberwise
    public struct Info: Sendable {

        public var title: String?

        public var author: String?

        public var subject: String?

        public var keywords: String?

        public var creator: String?

        public var producer: String?

        public var creationDate: ISO.`32000`.`2`.Date?

        public var modificationDate: ISO.`32000`.`2`.Date?
    }
}

extension ISO.`32000`.`2`.Document.Info: Swift.Equatable {}
extension ISO.`32000`.`2`.Document.Info: Swift.Hashable {}
