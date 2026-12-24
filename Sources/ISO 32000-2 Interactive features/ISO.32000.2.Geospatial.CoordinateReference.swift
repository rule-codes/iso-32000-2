public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Geospatial {

    public enum CoordinateReference: Sendable, Hashable {

        case epsg(Int)

        case wkt(String)
    }
}
