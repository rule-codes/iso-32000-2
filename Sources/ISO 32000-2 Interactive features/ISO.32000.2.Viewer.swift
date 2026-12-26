public import ISO_32000_2_Terms_and_definitions
import Product_Macro

extension ISO.`32000`.`2` {

    @Memberwise
    public struct Viewer: Sendable, Hashable, Codable {

        public var hideToolbar: Bool = false

        public var hideMenubar: Bool = false

        public var hideWindowUI: Bool = false

        public var fitWindow: Bool = false

        public var centerWindow: Bool = false

        public var displayDocTitle: Bool = false

        public var nonFullScreenPageMode: ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences.NonFullScreenPageMode = .useNone

        public var direction: ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences.Direction = .leftToRight

        public var view: View = .init()

        public var print: Print = .init()

        public var enforce: [ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences.EnforceableSetting] = []
    }
}

extension ISO.`32000`.`2`.Viewer {

    public static let `default` = Self()
}
