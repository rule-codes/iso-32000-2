public import ISO
public import ISO_32000_2

extension ISO.`32000`.`2`.Page {

    public enum Rotation: Int, Sendable, Hashable, Codable, CaseIterable {

        case quarter = 90

        case half = 180

        case threeQuarters = 270
    }
}
