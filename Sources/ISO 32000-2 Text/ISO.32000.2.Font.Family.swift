import Byte
import ISO_32000_2_Character_sets_and_encodings
import ISO_32000_2_Graphics
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions
import Ownership

extension ISO.`32000`.`2`.Font {

    public enum Family: String, Sendable, Hashable {
        case helvetica = "Helvetica"
        case times = "Times"
        case courier = "Courier"
        case symbol = "Symbol"
        case zapfDingbats = "ZapfDingbats"

        case custom = "Custom"
    }
}
