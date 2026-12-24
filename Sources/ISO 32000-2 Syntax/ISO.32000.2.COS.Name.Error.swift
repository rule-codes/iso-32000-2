import ASCII
import Binary
import Formatter
import IEEE_754
import ISO_32000_2_Character_sets_and_encodings
public import ISO_32000_2_Terms_and_definitions
import Standard_Library_Extensions

extension ISO.`32000`.`2`.COS.Name {

    public enum Error: Swift::Error, Sendable, Equatable {
        case empty
        case tooLong(_ byteCount: Int)
        case containsNullByte
        case containsWhitespace
    }
}

extension ISO.`32000`.`2`.COS.Name.Error: CustomStringConvertible {
    public var description: String {
        switch self {
        case .empty:
            return "Name cannot be empty"

        case .tooLong(let count):
            return
                "Name too long: \(count) bytes (max \(ISO.`32000`.`2`.COS.Name.Limits.maxLength))"

        case .containsNullByte:
            return "Name cannot contain null bytes"

        case .containsWhitespace:
            return "Name cannot contain whitespace"
        }
    }
}

extension ISO.`32000`.`2`.COS.Name.Error: Swift.Hashable {}
