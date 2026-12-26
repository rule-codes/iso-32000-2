import Geometry
import IETF_RFC_3986
import IETF_RFC_5646
import ISO_32000_2_Graphics
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions
import Product_Macro

extension ISO.`32000`.`2`.Annotation.Text {

    @Memberwise
    public struct Free: Sendable, Hashable {

        public var defaultAppearance: String

        public var quadding: Quadding = .leftJustified

        public var intent: Intent = .freeText

        public var calloutLine: [Double]?

        public var lineEnding: ISO.`32000`.`2`.InteractiveFeatures.Annotations.LineEnding = .none
    }
}
