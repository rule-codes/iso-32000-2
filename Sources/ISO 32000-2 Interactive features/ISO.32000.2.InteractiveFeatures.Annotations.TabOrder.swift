import Geometry
import IETF_RFC_3986
import IETF_RFC_5646
import ISO_32000_2_Graphics
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.InteractiveFeatures.Annotations {

    public enum TabOrder: String, Sendable, Hashable, Codable, CaseIterable {

        case row = "R"

        case column = "C"

        case structure = "S"

        case annotationArray = "A"

        case widgets = "W"
    }
}
