import Byte
import ISO_32000_2_Character_sets_and_encodings
import ISO_32000_2_Graphics
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions
import Ownership

extension ISO.`32000`.`2`.Font {

    public enum ZapfDingbats {}
}

extension ISO.`32000`.`2`.Font.ZapfDingbats {

    public static let regular = ISO.`32000`.`2`.Font(
        baseFontName: .zapfDingbats,
        resourceName: .f14,
        metrics: .zapfDingbats,
        pitch: .varied,
        weight: .regular,
        style: .normal,
        family: .zapfDingbats
    )
}
