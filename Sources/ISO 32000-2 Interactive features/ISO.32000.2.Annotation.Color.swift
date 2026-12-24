import Geometry
import IETF_RFC_3986
import IETF_RFC_5646
import ISO_32000_2_Graphics
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Annotation {

    public enum Color: Sendable, Hashable {

        case transparent

        case gray(Double)

        case rgb(red: Double, green: Double, blue: Double)

        case cmyk(cyan: Double, magenta: Double, yellow: Double, black: Double)
    }
}

extension ISO.`32000`.`2`.Annotation.Color {

    public static func rgb(
        _ red: Double,
        _ green: Double,
        _ blue: Double
    ) -> ISO.`32000`.`2`.Annotation.Color {
        .rgb(red: red, green: green, blue: blue)
    }
}
