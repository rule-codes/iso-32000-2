public import Geometry
public import ISO_32000_2_Terms_and_definitions
public import Interval
import Numeric
import Product_Macro
import Quantizer

extension ISO.`32000`.`2`.Graphics.State.Device {

    @Memberwise
    public struct Independent<TextState: Sendable>: Sendable {
        public var ctm: ISO.`32000`.`2`.Transform<ISO.`32000`.`2`.Space> = .identity

        public var strokingColorSpace: ISO.`32000`.`2`.Graphics.State.ColorSpace = .deviceGray

        public var nonstrokingColorSpace: ISO.`32000`.`2`.Graphics.State.ColorSpace = .deviceGray

        public var strokingColor: ISO.`32000`.`2`.Graphics.State.Color = .gray(0)

        public var nonstrokingColor: ISO.`32000`.`2`.Graphics.State.Color = .gray(0)

        public var textState: TextState

        public var lineWidth: ISO.`32000`.`2`.UserSpace.Width = .quantized(1)

        public var lineCap: ISO.`32000`.`2`.Graphics.State.Line.Cap = .butt

        public var lineJoin: ISO.`32000`.`2`.Graphics.State.Line.Join = .miter

        public var miterLimit: Scale<1, Double> = .init(10)

        public var dashPattern: ISO.`32000`.`2`.Graphics.State.Line.Dash.Pattern = .solid

        public var renderingIntent: ISO.`32000`.`2`.Graphics.State.Rendering.Intent = .relativeColorimetric

        public var strokeAdjustment: Bool = false

        public var blendMode: ISO.`32000`.`2`.Graphics.State.Blend.Mode = .normal

        public var softMask: ISO.`32000`.`2`.Graphics.State.SoftMask?

        public var strokingAlphaConstant: Interval.Unit<Double> = .one

        public var nonstrokingAlphaConstant: Interval.Unit<Double> = .one

        public var alphaSource: Bool = false

        public var blackPointCompensation: ISO.`32000`.`2`.Graphics.State.Compensation = .default
    }
}

extension ISO.`32000`.`2`.Graphics.State.Device.Independent: Equatable
where TextState: Equatable {}

extension ISO.`32000`.`2`.Graphics.State.Device.Independent: Hashable
where TextState: Hashable {}
