import Geometry
import IETF_RFC_3986
import IETF_RFC_5646
import ISO_32000_2_Graphics
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Annotation.Stamp {

    public enum IconName: String, Sendable, Hashable, Codable, CaseIterable {
        case approved = "Approved"
        case experimental = "Experimental"
        case notApproved = "NotApproved"
        case asIs = "AsIs"
        case expired = "Expired"
        case notForPublicRelease = "NotForPublicRelease"
        case confidential = "Confidential"
        case final = "Final"
        case sold = "Sold"
        case departmental = "Departmental"
        case forComment = "ForComment"
        case topSecret = "TopSecret"
        case draft = "Draft"
        case forPublicRelease = "ForPublicRelease"
    }
}
