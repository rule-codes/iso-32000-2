import Byte
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions
public import Ordinal

extension ISO.`32000`.`2`.Signature.Dictionary {

    public struct ByteRangePair: Sendable, Hashable {
        public var offset: Int
        public var length: Int

        public init(offset: Ordinal, length: Cardinal) {
            self.offset = Int(bitPattern: offset)
            self.length = Int(clamping: length)
        }
    }
}
