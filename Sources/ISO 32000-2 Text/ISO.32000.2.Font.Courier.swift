import Byte
import ISO_32000_2_Character_sets_and_encodings
import ISO_32000_2_Graphics
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions
import Ownership

extension ISO.`32000`.`2`.Font {

    public enum Courier {}
}

extension ISO.`32000`.`2`.Font.Courier {

    public static let regular = ISO.`32000`.`2`.Font(
        baseFontName: .courier,
        resourceName: .f9,
        metrics: .courier,
        pitch: .fixed,
        weight: .regular,
        style: .normal,
        family: .courier
    )

    public static let bold = ISO.`32000`.`2`.Font(
        baseFontName: .courierBold,
        resourceName: .f10,
        metrics: .courier,
        pitch: .fixed,
        weight: .bold,
        style: .normal,
        family: .courier
    )

    public static let oblique = ISO.`32000`.`2`.Font(
        baseFontName: .courierOblique,
        resourceName: .f11,
        metrics: .courier,
        pitch: .fixed,
        weight: .regular,
        style: .oblique,
        family: .courier
    )

    public static let boldOblique = ISO.`32000`.`2`.Font(
        baseFontName: .courierBoldOblique,
        resourceName: .f12,
        metrics: .courier,
        pitch: .fixed,
        weight: .bold,
        style: .oblique,
        family: .courier
    )
}
