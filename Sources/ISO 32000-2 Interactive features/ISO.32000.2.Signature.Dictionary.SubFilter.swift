import Byte
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Signature.Dictionary {

    public enum SubFilter: String, Sendable, Hashable, Codable, CaseIterable {

        case adbeX509RsaSha1 = "adbe.x509.rsa_sha1"

        case adbePkcs7Detached = "adbe.pkcs7.detached"

        case adbePkcs7Sha1 = "adbe.pkcs7.sha1"

        case etsiCadesDetached = "ETSI.CAdES.detached"

        case etsiRfc3161 = "ETSI.RFC3161"
    }
}
