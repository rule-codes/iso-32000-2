public import Byte
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Signature.Dictionary {

    public enum CertValue: Sendable, Hashable {

        case single([Byte])

        case chain([[Byte]])
    }
}
