import Geometry
import ISO_32000_2_Graphics
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Transition {

    public enum Motion: String, Sendable, Codable {

        case inward = "I"

        case outward = "O"
    }
}
