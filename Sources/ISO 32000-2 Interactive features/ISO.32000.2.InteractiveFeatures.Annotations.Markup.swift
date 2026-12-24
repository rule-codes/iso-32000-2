import Geometry
import IETF_RFC_3986
import IETF_RFC_5646
import ISO_32000_2_Graphics
public import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.InteractiveFeatures.Annotations {

    public struct Markup: Sendable, Hashable {

        public var title: String?

        public var richContents: String?

        public var creationDate: ISO.`32000`.`2`.Date?

        public var inReplyTo: String?

        public var subject: String?

        public var replyType: ReplyType?

        public var intent: String?

        public init(
            title: String? = nil,
            richContents: String? = nil,
            creationDate: ISO.`32000`.`2`.Date? = nil,
            inReplyTo: String? = nil,
            subject: String? = nil,
            replyType: ReplyType? = nil,
            intent: String? = nil
        ) {
            self.title = title
            self.richContents = richContents
            self.creationDate = creationDate
            self.inReplyTo = inReplyTo
            self.subject = subject
            self.replyType = replyType
            self.intent = intent
        }
    }
}
