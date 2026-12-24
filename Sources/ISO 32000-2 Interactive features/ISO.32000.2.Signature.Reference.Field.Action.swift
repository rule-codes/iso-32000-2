import Byte
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Signature.Reference.Field {

    public enum Action: String, Sendable, Hashable, Codable, CaseIterable {

        case all = "All"

        case include = "Include"

        case exclude = "Exclude"
    }
}
