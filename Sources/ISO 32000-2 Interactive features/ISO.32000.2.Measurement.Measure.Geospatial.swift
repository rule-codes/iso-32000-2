import Geometry
import ISO_32000_2_Graphics
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Measurement.Measure {

    public struct Geospatial: Sendable, Hashable {

        public var geoMeasure: ISO.`32000`.`2`.Geospatial.Measure?

        public init(geoMeasure: ISO.`32000`.`2`.Geospatial.Measure? = nil) {
            self.geoMeasure = geoMeasure
        }
    }
}
