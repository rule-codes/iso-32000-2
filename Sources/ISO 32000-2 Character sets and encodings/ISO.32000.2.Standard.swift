public import Byte
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2` {

    @frozen
    public struct Standard<Source: Swift::Collection> where Source.Element == Byte {
        public let source: Source

        @inlinable
        public init(_ source: Source) {
            self.source = source
        }
    }
}

extension ISO.`32000`.`2`.Standard {

    @inlinable
    public var isValid: Bool {
        source.allSatisfy { ISO.`32000`.`2`.StandardEncoding.decode($0) != nil }
    }
}

extension ISO.`32000`.`2`.Standard: Swift.Sendable where Source: Swift.Sendable {}
extension ISO.`32000`.`2`.Standard: Swift.Equatable where Source: Swift.Equatable {}
extension ISO.`32000`.`2`.Standard: Swift.Hashable where Source: Swift.Hashable {}
