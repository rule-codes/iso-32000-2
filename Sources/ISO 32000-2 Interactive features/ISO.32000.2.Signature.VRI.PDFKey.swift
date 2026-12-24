import Byte
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Signature.VRI {

    public enum PDFKey: String, CodingKey {
        case cert = "Cert"
        case crl = "CRL"
        case ocsp = "OCSP"
        case createdTime = "TU"
        case timestamp = "TS"
    }
}
