public import Byte
import ISO_32000_2_Character_sets_and_encodings
import ISO_32000_2_Graphics
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions
import Ownership

extension ISO.`32000`.`2`.Font {

    public struct WinAnsi: Sendable {
        @usableFromInline
        let font: ISO.`32000`.`2`.Font
    }
}

extension ISO.`32000`.`2`.Font.WinAnsi {

    @inlinable
    public func width<Bytes: Swift::Collection>(
        of bytes: Bytes,
        atSize fontSize: ISO.`32000`.`2`.UserSpace.Size<1>
    ) -> ISO.`32000`.`2`.UserSpace.Width where Bytes.Element == Byte {
        font.metrics.winAnsi.width(of: bytes, atSize: fontSize)
    }
}

extension ISO.`32000`.`2`.Font.WinAnsi: Swift.Equatable {}
extension ISO.`32000`.`2`.Font.WinAnsi: Swift.Hashable {}
