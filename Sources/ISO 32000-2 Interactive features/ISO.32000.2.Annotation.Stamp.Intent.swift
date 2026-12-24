import Geometry
import IETF_RFC_3986
import IETF_RFC_5646
import ISO_32000_2_Graphics
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Annotation.Stamp {

    public enum Intent: String, Sendable, Hashable, Codable, CaseIterable {

        case stampSnapshot = "StampSnapshot"

        case stampImage = "StampImage"

        case stamp = "Stamp"
    }
}
