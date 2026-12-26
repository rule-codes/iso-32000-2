import Geometry
import IETF_RFC_3986
import IETF_RFC_5646
import ISO_32000_2_Graphics
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions
import Product_Macro

extension ISO.`32000`.`2`.Annotation {

    @Memberwise
    public struct Line: Sendable, Hashable {

        public var startX: Double

        public var startY: Double

        public var endX: Double

        public var endY: Double

        public var startLineEnding: ISO.`32000`.`2`.InteractiveFeatures.Annotations.LineEnding = .none

        public var endLineEnding: ISO.`32000`.`2`.InteractiveFeatures.Annotations.LineEnding = .none

        public var interiorColor: Color?

        public var leaderLineLength: Double = 0

        public var leaderLineExtension: Double = 0

        public var leaderLineOffset: Double = 0

        public var hasCaption: Bool = false

        public var captionPosition: CaptionPosition = .inline

        public var captionOffsetX: Double = 0

        public var captionOffsetY: Double = 0

        public var intent: Intent?
    }
}
