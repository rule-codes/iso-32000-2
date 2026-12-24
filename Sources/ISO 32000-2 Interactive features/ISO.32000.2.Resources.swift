public import ISO
public import ISO_32000_2
public import ISO_32000_2_Graphics
public import ISO_32000_2_Syntax
public import ISO_32000_2_Text

extension ISO.`32000`.`2` {
    public struct Resources: Sendable {

        public var fonts: [COS.Name: Font]

        public var xObjects: [COS.Name: Image]

        public init() {
            self.fonts = [:]
            self.xObjects = [:]
        }

        public init(fonts: [COS.Name: Font], xObjects: [COS.Name: Image] = [:]) {
            self.fonts = fonts
            self.xObjects = xObjects
        }
    }
}

extension ISO.`32000`.`2`.Resources: Swift.Equatable {}
extension ISO.`32000`.`2`.Resources: Swift.Hashable {}
