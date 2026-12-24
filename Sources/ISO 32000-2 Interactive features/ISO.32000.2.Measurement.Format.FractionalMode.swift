import Geometry
import ISO_32000_2_Graphics
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Measurement.Format {

    public enum FractionalMode: String, Sendable, Hashable, Codable, CaseIterable {

        case decimal = "D"

        case fraction = "F"

        case round = "R"

        case truncate = "T"
    }
}
