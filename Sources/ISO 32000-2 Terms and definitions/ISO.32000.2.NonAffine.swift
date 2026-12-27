public import Geometry

extension ISO.`32000`.`2` {

    public struct NonAffine: Swift::Error, Sendable, Hashable {

        public init() {}
    }
}

extension ISO.`32000`.`2`.NonAffine {

    @inlinable
    package static func check<Space>(_ transform: ISO.`32000`.`2`.Transform<Space>) throws(Self) {
        guard transform[2, 0] == 0 && transform[2, 1] == 0 && transform[2, 2] == 1 else { throw Self() }
    }
}
