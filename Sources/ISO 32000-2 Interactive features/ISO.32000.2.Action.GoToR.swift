import IETF_RFC_3986
public import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Action {

    public struct GoToR: Sendable {

        public var file: ISO.`32000`.`2`.File.Specification

        public var destination: ISO.`32000`.`2`.Destination

        public var newWindow: Bool?

        public init(file: ISO.`32000`.`2`.File.Specification, destination: ISO.`32000`.`2`.Destination, newWindow: Bool? = nil) {
            self.file = file
            self.destination = destination
            self.newWindow = newWindow
        }
    }
}

extension ISO.`32000`.`2`.Action.GoToR: Swift.Equatable {}
extension ISO.`32000`.`2`.Action.GoToR: Swift.Hashable {}
