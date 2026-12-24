public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences {

    public enum Direction: String, Sendable, Hashable, Codable, CaseIterable {

        case leftToRight = "L2R"

        case rightToLeft = "R2L"
    }
}
