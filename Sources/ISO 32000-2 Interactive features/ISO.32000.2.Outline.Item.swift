import Geometry
public import IEC
public import IEC_61966
public import IEC_61966_2_1
import ISO_32000_2_Graphics
public import ISO_32000_2_Terms_and_definitions
import Product_Macro

extension ISO.`32000`.`2`.Outline {

    @Memberwise
    public struct Item: Sendable {

        public var title: String

        public var target: Target?

        public var children: [Item] = []

        public var isOpen: Bool = true

        public var color: IEC.`61966`.`2`.`1`.SRGB?

        public var flags: ItemOptions = []

        public init(
            title: String,
            destination: ISO.`32000`.`2`.Destination,
            children: [Item] = [],
            color: IEC.`61966`.`2`.`1`.SRGB? = nil,
            flags: ItemOptions = []
        ) {
            self.init(
                title: title,
                target: .destination(destination),
                children: children,
                color: color,
                flags: flags
            )
        }
    }
}

extension ISO.`32000`.`2`.Outline.Item {

    public var visibleDescendantCount: Int {
        var count = 0
        countVisible(into: &count)
        return count
    }

    func countVisible(into count: inout Int) {
        count &+= 1
        guard isOpen else { return }
        for child in children { child.countVisible(into: &count) }
    }
}

extension ISO.`32000`.`2`.Outline.Item: Swift.Equatable {}
extension ISO.`32000`.`2`.Outline.Item: Swift.Hashable {}
