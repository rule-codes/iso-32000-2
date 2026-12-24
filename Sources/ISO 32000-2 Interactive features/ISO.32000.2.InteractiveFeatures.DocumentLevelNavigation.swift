import Geometry
import IEC
import IEC_61966
import IEC_61966_2_1
import ISO_32000_2_Graphics
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.InteractiveFeatures {

    public enum DocumentLevelNavigation {}

}

extension ISO.`32000`.`2`.InteractiveFeatures.DocumentLevelNavigation {

    @available(*, deprecated, message: "use ISO.`32000`.`2`.Outline.Root")
    public typealias OutlineRoot = ISO.`32000`.`2`.Outline.Root

    @available(*, deprecated, message: "use ISO.`32000`.`2`.Outline.Item")
    public typealias OutlineItem = ISO.`32000`.`2`.Outline.Item

    @available(*, deprecated, message: "use ISO.`32000`.`2`.Outline.Target")
    public typealias OutlineItemTarget = ISO.`32000`.`2`.Outline.Target

    @available(*, deprecated, message: "use ISO.`32000`.`2`.Outline.ItemOptions")
    public typealias OutlineItemFlags = ISO.`32000`.`2`.Outline.ItemOptions

}
