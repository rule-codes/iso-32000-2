import Geometry
import IETF_RFC_3986
import IETF_RFC_5646
import ISO_32000_2_Graphics
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Annotation {

    public struct Popup: Sendable, Hashable {

        public var isOpen: Bool

        public init(isOpen: Bool = false) {
            self.isOpen = isOpen
        }
    }
}
