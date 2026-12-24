import Geometry
import IETF_RFC_3986
import IETF_RFC_5646
import ISO_32000_2_Graphics
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.InteractiveFeatures.Annotations.Border {

    public struct Style: Sendable, Hashable {

        public var width: Double

        public var style: Kind

        public var dashArray: [Double]?

        public init(
            width: Double = 1,
            style: Kind = .solid,
            dashArray: [Double]? = nil
        ) {
            self.width = width
            self.style = style
            self.dashArray = dashArray
        }
    }
}

extension ISO.`32000`.`2`.InteractiveFeatures.Annotations.Border.Style {

    public static let `default` = ISO.`32000`.`2`.InteractiveFeatures.Annotations.Border.Style()
}
