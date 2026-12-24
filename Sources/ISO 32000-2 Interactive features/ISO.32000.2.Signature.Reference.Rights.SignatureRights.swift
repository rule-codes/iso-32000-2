import Byte
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Signature.Reference.Rights {

    public struct SignatureRights: OptionSet, Sendable, Hashable {
        public let rawValue: Int
        public init(rawValue: Int) { self.rawValue = rawValue }
    }
}

extension ISO.`32000`.`2`.Signature.Reference.Rights.SignatureRights {

    public static let modify = ISO.`32000`.`2`.Signature.Reference.Rights
        .SignatureRights(rawValue: 1 << 0)
}
