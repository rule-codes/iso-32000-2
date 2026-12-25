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
        guard !headings.isEmpty else { return Root() }

        var next = headings.startIndex
        func item() -> Item {
            let heading = headings[next]
            next += 1

            var children: [Item] = []
            while next < headings.endIndex && headings[next].level > heading.level {
                children.append(item())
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
        while next < headings.endIndex {
            rootItems.append(item())
        }

        return Root(items: rootItems)
    }
}
