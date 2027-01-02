public import ASCII
public import Binary
import Formatter
import IEEE_754
import ISO_32000_2_Character_sets_and_encodings
public import ISO_32000_2_Terms_and_definitions
import Standard_Library_Extensions

extension ISO.`32000`.`2`.CarouselObjectSystem {

    public struct Stream: Sendable, Hashable {

        public var dictionary: ISO.`32000`.`2`.COS.Dictionary

        public var data: [Byte]

        public init(dictionary: ISO.`32000`.`2`.COS.Dictionary = [:], data: [Byte] = []) {
            self.dictionary = dictionary
            self.data = data
        }

        public init(data: [Byte]) {
            self.dictionary = [:]
            self.data = data
        }
    }
}

extension ISO.`32000`.`2`.COS.Stream: CustomStringConvertible {
    public var description: String {
        var syntax: [Byte] = []
        ISO.`32000`.`2`.COS.Dictionary.serialize(dictionary, into: &syntax)
        syntax.append(utf8: " stream<")
        syntax.append(utf8: "\(data.count)")
        syntax.append(utf8: " bytes>")
        return String(decoding: syntax, as: UTF8.self)
    }
}

extension ISO.`32000`.`2`.COS.Stream: Binary.Serializable {

    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ stream: Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        let length = ISO.`32000`.`2`.COS.Object.integer(Int64(stream.data.count))
        var isLengthWritten = false

        buffer.append(.ascii.lessThanSign)
        buffer.append(.ascii.lessThanSign)

        for (key, value) in stream.dictionary.sortedEntries where key != .length {
            if !isLengthWritten && .length < key {
                ISO.`32000`.`2`.COS.Dictionary.serialize(entry: .length, length, into: &buffer)
                isLengthWritten = true
            }
            ISO.`32000`.`2`.COS.Dictionary.serialize(entry: key, value, into: &buffer)
        }
        if !isLengthWritten {
            ISO.`32000`.`2`.COS.Dictionary.serialize(entry: .length, length, into: &buffer)
        }

        buffer.append(.ascii.greaterThanSign)
        buffer.append(.ascii.greaterThanSign)

        buffer.append(utf8: "\nstream\n")
        buffer.append(contentsOf: stream.data)
        buffer.append(utf8: "\nendstream")
    }
}
