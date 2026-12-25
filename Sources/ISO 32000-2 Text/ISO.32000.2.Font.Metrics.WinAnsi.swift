public import Byte
import ISO_32000_2_Character_sets_and_encodings
import ISO_32000_2_Graphics
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Font.Metrics {

    public struct WinAnsi: Sendable {
        @usableFromInline
        let metrics: ISO.`32000`.`2`.Font.Metrics
    }
}

extension ISO.`32000`.`2`.Font.Metrics.WinAnsi {

    @inlinable
    public func width(of byte: Byte) -> ISO.`32000`.`2`.FontDesign.Width {
        metrics.width(of: byte)
    }

    @inlinable
    public func width<Bytes: Swift::Collection>(of bytes: Bytes) -> ISO.`32000`.`2`.FontDesign.Width
    where Bytes.Element == Byte {
        metrics.width(of: bytes)
    }

    @inlinable
    public func width<Bytes: Swift::Collection>(
        of bytes: Bytes,
        atSize fontSize: ISO.`32000`.`2`.UserSpace.Size<1>
    ) -> ISO.`32000`.`2`.UserSpace.Width where Bytes.Element == Byte {
        metrics.width(of: bytes, atSize: fontSize)
    }
}
