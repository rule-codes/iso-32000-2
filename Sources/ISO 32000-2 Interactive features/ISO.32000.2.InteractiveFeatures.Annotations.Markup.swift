import Geometry
import IETF_RFC_3986
import IETF_RFC_5646
import ISO_32000_2_Graphics
public import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions
import Product_Macro

extension ISO.`32000`.`2`.InteractiveFeatures.Annotations {

    @Memberwise
    public struct Markup: Sendable, Hashable {

        public var title: String?

        public var richContents: String?

        public var creationDate: ISO.`32000`.`2`.Date?

        public var inReplyTo: String?

        public var subject: String?

        public var replyType: ReplyType?

        public var intent: String?
    }
}
