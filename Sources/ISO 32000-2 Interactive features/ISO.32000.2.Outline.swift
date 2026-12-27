public import Cardinal
public import Geometry
public import IEC
public import IEC_61966
public import IEC_61966_2_1
import ISO_32000_2_Graphics
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2` {

    public enum Outline {}
}

extension ISO.`32000`.`2`.Outline {

    public static func build(
        from headings: [(
            level: Int,
            title: String,
            pageIndex: Int,
            yPosition: ISO.`32000`.`2`.UserSpace.Y
        )],
        openToLevel: Cardinal = 1,
        color: IEC.`61966`.`2`.`1`.SRGB? = nil,
        flags: ItemOptions = []
    ) -> Root {
        typealias Heading = (level: Int, title: String, pageIndex: Int, yPosition: ISO.`32000`.`2`.UserSpace.Y)

        var rest = headings[...]
        func item(_ heading: Heading) -> Item {
            var children: [Item] = []
            while let next = rest.first, next.level > heading.level {
                rest = rest.dropFirst()
                children.append(item(next))
            }

            return Item(
                title: heading.title,
                target: .destination(
                    .xyz(page: heading.pageIndex, left: nil, top: heading.yPosition, zoom: nil)
                ),
                children: children,
                isOpen: heading.level <= Int(clamping: openToLevel),
                color: color,
                flags: flags
            )
        }

        var rootItems: [Item] = []
        rootItems.reserveCapacity(headings.count)
        while let heading = rest.popFirst() {
            rootItems.append(item(heading))
        }

        return Root(items: rootItems)
    }
}
