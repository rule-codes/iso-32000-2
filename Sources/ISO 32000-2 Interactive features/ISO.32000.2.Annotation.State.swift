import Geometry
import IETF_RFC_3986
import IETF_RFC_5646
import ISO_32000_2_Graphics
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Annotation {

    public enum State: Sendable, Hashable {

        case marked

        case unmarked

        case accepted

        case rejected

        case cancelled

        case completed

        case none
    }
}

extension ISO.`32000`.`2`.Annotation.State {

    public var stateModel: ISO.`32000`.`2`.Annotation.StateModel {
        switch self {
        case .marked, .unmarked:
            return .marked

        case .accepted, .rejected, .cancelled, .completed, .none:
            return .review
        }
    }

    public var rawValue: String {
        switch self {
        case .marked: return "Marked"
        case .unmarked: return "Unmarked"
        case .accepted: return "Accepted"
        case .rejected: return "Rejected"
        case .cancelled: return "Cancelled"
        case .completed: return "Completed"
        case .none: return "None"
        }
    }
}
