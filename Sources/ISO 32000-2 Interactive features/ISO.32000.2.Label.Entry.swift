public import Cardinal
import Geometry
import ISO_32000_2_Graphics
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Label {

    public struct Entry: Sendable, Equatable, Hashable, Codable {

        public var style: Style?

        public var prefix: String?

        public var start: Int

        public init(
            style: Style? = nil,
            prefix: String? = nil,
            start: Cardinal = 1
        ) {
            self.style = style
            self.prefix = prefix
            self.start = Int(clamping: start)
        }
    }
}
