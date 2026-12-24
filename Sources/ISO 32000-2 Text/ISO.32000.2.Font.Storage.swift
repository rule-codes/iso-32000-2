import Byte
import ISO_32000_2_Character_sets_and_encodings
import ISO_32000_2_Graphics
public import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions
import Ownership

extension ISO.`32000`.`2`.Font {

    struct Storage: Sendable {
        let baseFontName: ISO.`32000`.`2`.COS.Name
        let resourceName: ISO.`32000`.`2`.COS.Name
        let metrics: ISO.`32000`.`2`.Font.Metrics
        let isMonospaced: Bool
        let weight: Weight
        let style: Style
        let family: Family
        let embeddedSource: ISO.`32000`.`2`.Font.Embedded?
    }
}
