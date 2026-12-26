import Byte
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions
import Product_Macro

extension ISO.`32000`.`2`.Signature.Reference {

    @Memberwise
    public struct Rights: Sendable, Hashable {

        public var document: DocumentRights = []

        public var message: String?

        public var version: Version = .v2_2

        public var annots: AnnotRights = []

        public var form: FormRights = []

        public var signature: SignatureRights = []

        public var embeddedFiles: EmbeddedFileRights = []

        public var enforceRestrictions: Bool = false
    }
}
