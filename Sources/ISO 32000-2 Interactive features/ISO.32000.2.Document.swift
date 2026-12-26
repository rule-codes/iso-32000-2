public import ISO
public import ISO_32000_2
public import ISO_32000_2_Syntax
import Product_Macro

extension ISO.`32000`.`2` {

    @Memberwise
    public struct Document: Sendable {

        public var version: Version = .default

        public var info: Info?

        public var pages: [Page] = []

        public var outline: Outline.Root?

        public var viewer: Viewer?
    }
}

extension ISO.`32000`.`2`.Document: Swift.Equatable {}
extension ISO.`32000`.`2`.Document: Swift.Hashable {}
