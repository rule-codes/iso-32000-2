import Byte
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Signature.Reference {

    public enum TransformParams: Sendable, Hashable {
        case docMDP(ISO.`32000`.`2`.Signature.Reference.Document)
        case ur(ISO.`32000`.`2`.Signature.Reference.Rights)
        case fieldMDP(ISO.`32000`.`2`.Signature.Reference.Field)
    }
}
