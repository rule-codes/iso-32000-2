import Geometry
import IETF_RFC_3986
import IETF_RFC_5646
import ISO_32000_2_Graphics
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Annotation.Shape {

    public enum Kind: String, Sendable, Hashable, Codable, CaseIterable {
        case square = "Square"
        case circle = "Circle"
    }
}
