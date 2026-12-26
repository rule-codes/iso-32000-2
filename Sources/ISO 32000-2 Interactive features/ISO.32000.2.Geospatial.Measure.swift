public import ISO_32000_2_Terms_and_definitions
import Product_Macro

extension ISO.`32000`.`2`.Geospatial {

    @Memberwise
    public struct Measure: Sendable, Hashable {

        public var bounds: [Double]?

        public var gcs: CoordinateSystem

        public var dcs: CoordinateSystem?

        public var pdu: PreferredDisplayUnits?

        public var gpts: [Double]

        public var lpts: [Double]?

        public var pcsm: [Double]?
    }
}
