import Byte
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Signature.Reference {

    public enum DigestMethod: String, Sendable, Hashable, Codable, CaseIterable {

        case md5 = "MD5"

        case sha1 = "SHA1"

        case sha256 = "SHA256"

        case sha384 = "SHA384"

        case sha512 = "SHA512"

        case ripemd160 = "RIPEMD160"
    }
}
