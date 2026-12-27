public import Byte
import ISO_32000_2_Character_sets_and_encodings
import ISO_32000_2_Graphics
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.FontDesign.Width {

    @inlinable
    public func scaled(
        by fontSize: ISO.`32000`.`2`.UserSpace.Size<1>,
        unitsPerEm: ISO.`32000`.`2`.Font.UnitsPerEm = .thousand
    ) -> ISO.`32000`.`2`.UserSpace.Width {
        let scale = fontSize.length.underlying / Double(unitsPerEm.count)
        return ISO.`32000`.`2`.UserSpace.Width.quantized(Double(self.underlying) * scale)
    }
}

extension ISO.`32000`.`2`.FontDesign.Height {

    @inlinable
    public func scaled(
        by fontSize: ISO.`32000`.`2`.UserSpace.Size<1>,
        unitsPerEm: ISO.`32000`.`2`.Font.UnitsPerEm = .thousand
    ) -> ISO.`32000`.`2`.UserSpace.Height {
        let scale = fontSize.length.underlying / Double(unitsPerEm.count)
        return ISO.`32000`.`2`.UserSpace.Height.quantized(Double(self.underlying) * scale)
    }
}
