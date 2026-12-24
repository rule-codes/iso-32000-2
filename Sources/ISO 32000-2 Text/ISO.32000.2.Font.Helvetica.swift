import Byte
import ISO_32000_2_Character_sets_and_encodings
import ISO_32000_2_Graphics
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions
import Ownership

extension ISO.`32000`.`2`.Font {

    public enum Helvetica {}
}

extension ISO.`32000`.`2`.Font.Helvetica {

    public static let regular = ISO.`32000`.`2`.Font(
        baseFontName: .helvetica,
        resourceName: .f1,
        metrics: .helvetica,
        pitch: .varied,
        weight: .regular,
        style: .normal,
        family: .helvetica
    )

    public static let bold = ISO.`32000`.`2`.Font(
        baseFontName: .helveticaBold,
        resourceName: .f2,
        metrics: .helveticaBold,
        pitch: .varied,
        weight: .bold,
        style: .normal,
        family: .helvetica
    )

    public static let oblique = ISO.`32000`.`2`.Font(
        baseFontName: .helveticaOblique,
        resourceName: .f3,
        metrics: .helvetica,
        pitch: .varied,
        weight: .regular,
        style: .oblique,
        family: .helvetica
    )

    public static let boldOblique = ISO.`32000`.`2`.Font(
        baseFontName: .helveticaBoldOblique,
        resourceName: .f4,
        metrics: .helveticaBold,
        pitch: .varied,
        weight: .bold,
        style: .oblique,
        family: .helvetica
    )
}
