import Geometry
import IETF_RFC_3986
import IETF_RFC_5646
import ISO_32000_2_Graphics
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Annotation {

    public struct Caret: Sendable, Hashable {

        public var rectangleDifferences: Shape.RectangleDifferences?

        public var symbol: Symbol

        public init(
            rectangleDifferences: Shape.RectangleDifferences? = nil,
            symbol: Symbol = .none
        ) {
            self.rectangleDifferences = rectangleDifferences
            self.symbol = symbol
        }
    }
}
