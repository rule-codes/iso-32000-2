import Byte
import ISO_32000_2_Character_sets_and_encodings
import ISO_32000_2_Graphics
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions
import Ownership

extension ISO.`32000`.`2`.Font {

    public enum Times {}
}

extension ISO.`32000`.`2`.Font.Times {

    public static let regular = ISO.`32000`.`2`.Font(
        baseFontName: .timesRoman,
        resourceName: .f5,
        metrics: .timesRoman,
        pitch: .varied,
        weight: .regular,
        style: .normal,
        family: .times
    )

    public static let bold = ISO.`32000`.`2`.Font(
        baseFontName: .timesBold,
        resourceName: .f6,
        metrics: .timesBold,
        pitch: .varied,
        weight: .bold,
        style: .normal,
        family: .times
    )

    public static let italic = ISO.`32000`.`2`.Font(
        baseFontName: .timesItalic,
        resourceName: .f7,
        metrics: .timesRoman,
        pitch: .varied,
        weight: .regular,
        style: .italic,
        family: .times
    )

    public static let boldItalic = ISO.`32000`.`2`.Font(
        baseFontName: .timesBoldItalic,
        resourceName: .f8,
        metrics: .timesBold,
        pitch: .varied,
        weight: .bold,
        style: .italic,
        family: .times
    )
}
