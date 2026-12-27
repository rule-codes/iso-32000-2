import ASCII
import Byte

extension ASCII.Hexadecimal {

    static func append<Buffer: RangeReplaceableCollection>(
        _ byte: UInt8,
        to buffer: inout Buffer
    ) where Buffer.Element == Byte {
        buffer.append(digit(byte >> 4))
        buffer.append(digit(byte & 0x0F))
    }

    private static func digit(_ value: UInt8) -> Byte {
        let nibble = value & 0x0F
        return Byte(bitPattern: nibble < 10 ? 0x30 + nibble : 0x37 + nibble)
    }
}
