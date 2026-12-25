import ISO_32000_2_Graphics
public import ISO_32000_2_Terms_and_definitions
import Space

extension ISO.`32000`.`2`.Text {

    public enum StateParametersAndOperators {}

}

extension ISO.`32000`.`2`.Text.StateParametersAndOperators {

    @available(*, deprecated, message: "use ISO.`32000`.`2`.Text.Rendering.Mode")
    public typealias RenderingMode = ISO.`32000`.`2`.Text.Rendering.Mode
}
