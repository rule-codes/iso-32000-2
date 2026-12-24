public import ISO
public import ISO_32000_2
public import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions

@_spi(Internal) public import struct Geometry.Tagged

extension ISO.`32000`.`2`.COS.Object {

    public init(_ rect: ISO.`32000`.`2`.UserSpace.Rectangle) {
        self = .array([
            .real(rect.llx.underlying),
            .real(rect.lly.underlying),
            .real(rect.urx.underlying),
            .real(rect.ury.underlying),
        ])
    }
}
