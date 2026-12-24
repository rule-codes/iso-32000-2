import Geometry
import IETF_RFC_3986
import IETF_RFC_5646
import ISO_32000_2_Graphics
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Annotation.Text {

    public struct Free: Sendable, Hashable {

        public var defaultAppearance: String

        public var quadding: Quadding

        public var intent: Intent

        public var calloutLine: [Double]?

        public var lineEnding: ISO.`32000`.`2`.InteractiveFeatures.Annotations.LineEnding

        public init(
            defaultAppearance: String,
            quadding: Quadding = .leftJustified,
            intent: Intent = .freeText,
            calloutLine: [Double]? = nil,
            lineEnding: ISO.`32000`.`2`.InteractiveFeatures.Annotations.LineEnding = .none
        ) {
            self.defaultAppearance = defaultAppearance
            self.quadding = quadding
            self.intent = intent
            self.calloutLine = calloutLine
            self.lineEnding = lineEnding
        }
    }
}
