import Geometry
import IETF_RFC_3986
import IETF_RFC_5646
import ISO_32000_2_Graphics
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.InteractiveFeatures.Annotations {

    public struct Border: Sendable, Hashable {

        public var horizontalRadius: Double

        public var verticalRadius: Double

        public var width: Double

        public var dashArray: [Double]?

        public init(
            horizontalRadius: Double = 0,
            verticalRadius: Double = 0,
            width: Double = 1,
            dashArray: [Double]? = nil
        ) {
            self.horizontalRadius = horizontalRadius
            self.verticalRadius = verticalRadius
            self.width = width
            self.dashArray = dashArray
        }
    }
}

extension ISO.`32000`.`2`.InteractiveFeatures.Annotations.Border {

    public static let `default` = ISO.`32000`.`2`.InteractiveFeatures.Annotations.Border()

    public static let none = ISO.`32000`.`2`.InteractiveFeatures.Annotations.Border(width: 0)
}
