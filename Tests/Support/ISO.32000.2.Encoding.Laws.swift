public import Byte_Test_Support
public import ISO_32000_2_Character_sets_and_encodings
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2` {
    public enum Laws {}
}

extension ISO.`32000`.`2`.Laws {
    public static func roundtrip<Encoding: ISO.`32000`.`2`.Encoding>(_ type: Encoding.Type, _ byte: Byte) -> Bool {
        guard let scalar = Encoding.decode(byte) else { return true }
        return Encoding.canEncode(scalar) && Encoding.encode(scalar).flatMap(Encoding.decode) == scalar
    }
}
