import Geometry
import IETF_RFC_3986
import IETF_RFC_5646
import ISO_32000_2_Graphics
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Annotation.Text.Markup {

    public enum Kind: Sendable, Hashable {

        case highlight(ISO.`32000`.`2`.Annotation.Color)

        case underline

        case strikeOut

        case squiggly
    }
}
