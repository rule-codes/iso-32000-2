import IETF_RFC_3986
public import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Action {

    public struct Thread: Sendable, Hashable {

        public var file: ISO.`32000`.`2`.File.Specification?

        public var thread: Target

        public var bead: Bead?

        public init(
            thread: Target,
            file: ISO.`32000`.`2`.File.Specification? = nil,
            bead: Bead? = nil
        ) {
            self.thread = thread
            self.file = file
            self.bead = bead
        }
    }
}
