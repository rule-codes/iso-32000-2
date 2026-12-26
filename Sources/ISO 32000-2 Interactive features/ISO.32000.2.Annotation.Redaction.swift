public import Geometry
import IETF_RFC_3986
import IETF_RFC_5646
import ISO_32000_2_Graphics
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions
import Product_Macro

extension ISO.`32000`.`2`.Annotation {

    @Memberwise
    public struct Redaction: Sendable, Hashable {

        public var quadPoints: [Geometry<Double, ISO.`32000`.`2`.UserSpace>.Quadrilateral]?

        public var interiorColor: Color?

        public var overlayText: String?

        public var repeatText: Bool = false

        public var quadding: ISO.`32000`.`2`.Annotation.Text.Free.Quadding = .leftJustified
    }
}
