import ISO_32000_2_Graphics
public import ISO_32000_2_Terms_and_definitions
import Product_Macro
import Space

extension ISO.`32000`.`2`.Text {

    @Memberwise
    public struct State: Sendable, Equatable, Hashable {

        public var characterSpacing: ISO.`32000`.`2`.TextSpace.Dx = .quantized(0)

        public var wordSpacing: ISO.`32000`.`2`.TextSpace.Dx = .quantized(0)

        public var horizontalScaling: Scale<1, Double> = 100

        public var leading: ISO.`32000`.`2`.TextSpace.Dy = .quantized(0)

        public var font: Font.Reference?

        public var fontSize: ISO.`32000`.`2`.UserSpace.Size<1>?

        public var renderingMode: Rendering.Mode = .fill

        public var rise: ISO.`32000`.`2`.TextSpace.Dy = .quantized(0)

        public var knockout: Bool = true
    }
}

#if !hasFeature(Embedded)
    extension ISO.`32000`.`2`.Text.State: Codable {}
#endif
