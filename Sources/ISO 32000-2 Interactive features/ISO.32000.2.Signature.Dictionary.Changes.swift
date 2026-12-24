import Byte
public import Cardinal
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Signature.Dictionary {

    public struct Changes: Sendable, Hashable {
        public var pagesAltered: Int
        public var fieldsAltered: Int
        public var fieldsFilled: Int

        public init(pagesAltered: Cardinal, fieldsAltered: Cardinal, fieldsFilled: Cardinal) {
            self.pagesAltered = Int(clamping: pagesAltered)
            self.fieldsAltered = Int(clamping: fieldsAltered)
            self.fieldsFilled = Int(clamping: fieldsFilled)
        }
    }
}
