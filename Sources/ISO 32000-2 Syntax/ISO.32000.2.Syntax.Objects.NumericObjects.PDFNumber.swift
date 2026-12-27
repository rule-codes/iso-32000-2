public import ASCII
public import Binary
import Formatter
import IEEE_754
import ISO_32000_2_Character_sets_and_encodings
public import ISO_32000_2_Terms_and_definitions
import Standard_Library_Extensions

extension ISO.`32000`.`2`.Syntax.Objects.NumericObjects {

    public struct PDFNumber: Sendable, Binary.Serializable {
        public let value: Double
    }
}

extension ISO.`32000`.`2`.Syntax.Objects.NumericObjects.PDFNumber {
    public static func serialize<Buffer>(
        _ number: ISO.`32000`.`2`.Syntax.Objects.NumericObjects.PDFNumber,
        into buffer: inout Buffer
    ) where Buffer: RangeReplaceableCollection, Buffer.Element == Byte {
        serializeReal(number.value, into: &buffer)
    }

    static func serializeReal<Buffer: RangeReplaceableCollection>(
        _ value: Double,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {

        guard IEEE.`754`.Classification.isFinite(value) else {
            buffer.append(.ascii.0)
            return
        }

        let magnitude = value.magnitude
        let isNegative = value.sign == .minus

        let intPart: UInt64 = magnitude >= 0x1p64 ? UInt64.max : UInt64(magnitude)

        var fracDigits: UInt64 = 0
        if magnitude < 0x1p53 {
            let fracPart = magnitude - Double(intPart)
            fracDigits = UInt64((fracPart * 100_000).rounded())
        }

        var carriedIntPart = intPart
        if fracDigits >= 100_000 {
            fracDigits = 0
            if carriedIntPart < UInt64.max { carriedIntPart += 1 }
        }

        if isNegative && !(carriedIntPart == 0 && fracDigits == 0) {
            buffer.append(.ascii.hyphen)
        }
        ASCII.Decimal.serialize(carriedIntPart, into: &buffer)

        if fracDigits != 0 {
            buffer.append(.ascii.period)

            let digits: InlineArray<5, UInt64> = [
                fracDigits / 10_000 % 10,
                fracDigits / 1_000 % 10,
                fracDigits / 100 % 10,
                fracDigits / 10 % 10,
                fracDigits % 10,
            ]

            var count = 5
            if fracDigits % 10_000 == 0 {
                count = 1
            } else if fracDigits % 1_000 == 0 {
                count = 2
            } else if fracDigits % 100 == 0 {
                count = 3
            } else if fracDigits % 10 == 0 {
                count = 4
            }

            for index in digits.indices where index < count {
                buffer.append(Byte(bitPattern: 0x30 + UInt8(digits[index] % 10)))
            }
        }
    }
}

extension ISO.`32000`.`2`.Syntax.Objects.NumericObjects.PDFNumber: Swift.Equatable {}
extension ISO.`32000`.`2`.Syntax.Objects.NumericObjects.PDFNumber: Swift.Hashable {}
