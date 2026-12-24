import Geometry
import IETF_RFC_3986
import IETF_RFC_5646
import ISO_32000_2_Graphics
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.InteractiveFeatures.Annotations.Markup {

    public enum ReplyType: String, Sendable, Hashable, Codable, CaseIterable {

        case reply = "R"

        case group = "Group"
    }
}
