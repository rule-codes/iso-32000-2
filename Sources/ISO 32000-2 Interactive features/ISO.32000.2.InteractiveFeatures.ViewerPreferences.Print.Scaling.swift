public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences.Print {

    public enum Scaling: String, Sendable, Hashable, Codable, CaseIterable {

        case none = "None"

        case appDefault = "AppDefault"
    }
}
