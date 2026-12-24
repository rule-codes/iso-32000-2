import Geometry
import IEC
import IEC_61966
import IEC_61966_2_1
import ISO_32000_2_Graphics
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.InteractiveFeatures.DocumentLevelNavigation {

    public enum NavigatorLayout: String, Sendable, Hashable, Codable, CaseIterable {

        case details = "D"

        case tile = "T"

        case hidden = "H"

        case filmStrip = "FilmStrip"

        case freeForm = "FreeForm"

        case linear = "Linear"

        case tree = "Tree"
    }
}
