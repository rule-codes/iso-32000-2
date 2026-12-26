import IETF_RFC_3986
public import ISO_32000_2_Terms_and_definitions
import Product_Macro

extension ISO.`32000`.`2`.Action {

    @Memberwise
    public struct AnnotationTriggers: Sendable, Hashable {

        public var cursorEnter: JavaScript?

        public var cursorExit: JavaScript?

        public var mouseDown: JavaScript?

        public var mouseUp: JavaScript?

        public var focus: JavaScript?

        public var blur: JavaScript?

        public var pageOpen: JavaScript?

        public var pageClose: JavaScript?

        public var pageVisible: JavaScript?

        public var pageInvisible: JavaScript?
    }
}
