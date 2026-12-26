import IETF_RFC_3986
public import ISO_32000_2_Terms_and_definitions
import Product_Macro

extension ISO.`32000`.`2`.Form.Field.Signature {

    @Memberwise
    public struct Seed: Sendable, Hashable {

        public var flags: Options = []

        public var filter: String?

        public var subFilter: [String]?

        public var certConstraints: CertConstraints?

        public var digestMethod: [String]?

        public var reasons: [String]?

        public var legalAttestation: [String]?

        public var timeStampServer: String?
    }
}
