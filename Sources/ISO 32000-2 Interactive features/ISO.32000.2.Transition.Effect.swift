import Geometry
import ISO_32000_2_Graphics
public import ISO_32000_2_Terms_and_definitions
import Product_Macro

extension ISO.`32000`.`2`.Transition {

    @Memberwise
    public struct Effect: Sendable {

        public var style: Style = .replace

        public var duration: Double = 1.0

        public var dimension: Dimension?

        public var motion: Motion?

        public var direction: Direction?

        public var scale: Double?

        public var opaque: Bool?
    }
}

extension ISO.`32000`.`2`.Transition.Effect: Swift.Equatable {}
extension ISO.`32000`.`2`.Transition.Effect: Swift.Hashable {}
