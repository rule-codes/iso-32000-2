import Byte
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions
public import Ordinal

extension ISO.`32000`.`2`.Signature {

    public struct Reference: Sendable, Hashable {

        public var transformMethod: TransformMethod

        public var transformParams: TransformParams?

        public var data: Int?

        public var digestMethod: DigestMethod

        public init(
            transformMethod: TransformMethod,
            transformParams: TransformParams? = nil,
            data: Ordinal? = nil,
            digestMethod: DigestMethod
        ) {
            self.transformMethod = transformMethod
            self.transformParams = transformParams
            self.data = data.map { Int(bitPattern: $0) }
            self.digestMethod = digestMethod
        }
    }
}
