import Geometry
import IETF_RFC_3986
import IETF_RFC_5646
import ISO_32000_2_Graphics
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Annotation {

    public struct Shape: Sendable, Hashable {

        public var kind: Kind

        public var interiorColor: Color?

        public var rectangleDifferences: RectangleDifferences?

        public init(
            kind: Kind,
            interiorColor: Color? = nil,
            rectangleDifferences: RectangleDifferences? = nil
        ) {
            self.kind = kind
            self.interiorColor = interiorColor
            self.rectangleDifferences = rectangleDifferences
        }
    }
}
