import Byte
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Signature {

    public struct DSS: Sendable, Hashable {

        public var vri: [String: VRI]?

        public var certs: [Int]?

        public var ocsps: [Int]?

        public var crls: [Int]?

        public init(
            vri: [String: VRI]? = nil,
            certs: [Int]? = nil,
            ocsps: [Int]? = nil,
            crls: [Int]? = nil
        ) {
            self.vri = vri
            self.certs = certs
            self.ocsps = ocsps
            self.crls = crls
        }
    }
}
