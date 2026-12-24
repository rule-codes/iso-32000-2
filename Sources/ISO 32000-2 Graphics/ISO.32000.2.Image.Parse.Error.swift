internal import Binary
import Byte
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions
import Synchronization

extension ISO.`32000`.`2`.Image.Parse {

    public enum Error: Swift::Error, Sendable, Hashable {

        case invalidHeader

        case unsupportedColorSpace(components: Int)

        case truncatedData

        case missingMarker

        case unsupportedFormat
    }
}
