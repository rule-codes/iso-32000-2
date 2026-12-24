import Geometry
public import IETF_RFC_3986
import IETF_RFC_5646
import ISO_32000_2_Graphics
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Annotation.Link {

    public enum Target: Sendable, Hashable {

        case uri(IETF.RFC.`3986`.URI)

        case destination(ISO.`32000`.`2`.Destination)
    }
}
