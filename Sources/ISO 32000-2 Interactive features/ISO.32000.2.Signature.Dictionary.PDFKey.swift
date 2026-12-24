import Byte
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Signature.Dictionary {

    public enum PDFKey: String, CodingKey {
        case type = "Type"
        case filter = "Filter"
        case subFilter = "SubFilter"
        case contents = "Contents"
        case cert = "Cert"
        case byteRange = "ByteRange"
        case reference = "Reference"
        case changes = "Changes"
        case name = "Name"
        case signingTime = "M"
        case location = "Location"
        case reason = "Reason"
        case contactInfo = "ContactInfo"
        case handlerVersion = "R"
        case formatVersion = "V"
        case propBuild = "Prop_Build"
        case propAuthTime = "Prop_AuthTime"
        case propAuthType = "Prop_AuthType"
    }
}
