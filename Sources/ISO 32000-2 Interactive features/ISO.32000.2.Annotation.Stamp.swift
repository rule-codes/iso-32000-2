import Geometry
import IETF_RFC_3986
import IETF_RFC_5646
import ISO_32000_2_Graphics
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Annotation {

    public struct Stamp: Sendable, Hashable {

        public var iconName: IconName

        public var intent: Intent

        public init(
            iconName: IconName = .draft,
            intent: Intent = .stamp
        ) {
            self.iconName = iconName
            self.intent = intent
        }
    }
}
