import Geometry
import IETF_RFC_3986
import IETF_RFC_5646
import ISO_32000_2_Graphics
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.InteractiveFeatures.Annotations {

    public struct Appearance: Sendable, Hashable {

        public var normal: Entry

        public var rollover: Entry?

        public var down: Entry?

        public init(
            normal: Entry,
            rollover: Entry? = nil,
            down: Entry? = nil
        ) {
            self.normal = normal
            self.rollover = rollover
            self.down = down
        }
    }
}
