import Geometry
import IETF_RFC_3986
import IETF_RFC_5646
import ISO_32000_2_Graphics
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions
import Product_Macro

extension ISO.`32000`.`2`.Annotation {

    @Memberwise
    public struct Poly: Sendable, Hashable {

        public var kind: Kind

        public var vertices: [Double]

        public var startLineEnding: ISO.`32000`.`2`.InteractiveFeatures.Annotations.LineEnding?

        public var endLineEnding: ISO.`32000`.`2`.InteractiveFeatures.Annotations.LineEnding?

        public var interiorColor: Color?

        public var intent: Intent?
    }
}
