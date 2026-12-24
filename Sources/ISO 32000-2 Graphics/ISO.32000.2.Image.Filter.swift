internal import Binary
import Byte
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions
import Synchronization

extension ISO.`32000`.`2`.Image {

    public enum Filter: Sendable, Hashable {

        case dctDecode

        case flateDecode
    }
}
