import Byte
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Signature.Reference {

    public enum TransformMethod: String, Sendable, Hashable, Codable, CaseIterable {

        case docMDP = "DocMDP"

        case ur = "UR"

        case fieldMDP = "FieldMDP"
    }
}
