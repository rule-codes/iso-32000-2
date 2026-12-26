import Geometry
import ISO_32000_2_Graphics
public import ISO_32000_2_Terms_and_definitions
import Product_Macro

extension ISO.`32000`.`2`.Measurement.Measure {

    @Memberwise
    public struct Rectilinear: Sendable, Hashable {

        public var scaleRatio: String

        public var x: [ISO.`32000`.`2`.Measurement.Format]

        public var y: [ISO.`32000`.`2`.Measurement.Format]?

        public var distance: [ISO.`32000`.`2`.Measurement.Format]

        public var area: [ISO.`32000`.`2`.Measurement.Format]

        public var angle: [ISO.`32000`.`2`.Measurement.Format]?

        public var slope: [ISO.`32000`.`2`.Measurement.Format]?

        public var origin: Origin?

        public var cyx: Double?
    }
}
