import Geometry
import IETF_RFC_3986
import IETF_RFC_5646
import ISO_32000_2_Graphics
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Annotation {

    public struct Text: Sendable, Hashable {

        public var isOpen: Bool

        public var iconName: IconName

        public var state: State?

        public init(
            isOpen: Bool = false,
            iconName: IconName = .note,
            state: State? = nil
        ) {
            self.isOpen = isOpen
            self.iconName = iconName
            self.state = state
        }
    }
}
