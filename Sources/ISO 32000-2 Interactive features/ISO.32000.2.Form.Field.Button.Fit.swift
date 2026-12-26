import IETF_RFC_3986
public import ISO_32000_2_Terms_and_definitions
import Product_Macro

extension ISO.`32000`.`2`.Form.Field.Button {

    @Memberwise
    public struct Fit: Sendable, Hashable {

        public var scaleMode: ScaleMode = .always

        public var proportional: Bool = true

        public var horizontalAlignment: Double = 0.5

        public var verticalAlignment: Double = 0.5

        public var fitToBounds: Bool = false
    }
}
