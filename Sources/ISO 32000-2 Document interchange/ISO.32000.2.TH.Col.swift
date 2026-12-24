import Binary
import Byte
public import Cardinal
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions
import Standard_Library_Extensions

extension ISO.`32000`.`2`.TH {

    public struct Col: Sendable, Hashable {

        public var span: Int

        public init(span: Cardinal = 1) {
            self.span = Int(clamping: span)
        }
    }
}
