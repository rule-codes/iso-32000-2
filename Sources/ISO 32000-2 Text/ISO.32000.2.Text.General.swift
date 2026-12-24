public import Byte
import ISO_32000_2_Character_sets_and_encodings
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2` {

    public struct Text: Sendable, Equatable, Hashable {

        public var content: [Byte]

        public var unencodable: [Unicode.Scalar]

        public var state: State

        public init(_ string: String, state: State = .init()) {
            let encoded = [Byte].encoded(
                string,
                encoding: ISO.`32000`.`2`.WinAnsiEncoding.self,
                preservingControlChars: false
            )
            self.content = encoded.bytes
            self.unencodable = encoded.unencodable
            self.state = state
        }

        public init(bytes: [Byte], state: State = .init()) {
            self.content = bytes
            self.unencodable = []
            self.state = state
        }
    }
}

extension ISO.`32000`.`2`.Text {

    public var string: String? {
        String(winAnsi: content)
    }
}
