public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Geospatial {

    public struct Geographic: Sendable, Hashable {

        public var reference: CoordinateReference

        public init(reference: CoordinateReference) {
            self.reference = reference
        }
    }
}
