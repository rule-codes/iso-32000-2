import Geometry
import IEC
import IEC_61966
import IEC_61966_2_1
import ISO_32000_2_Graphics
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.InteractiveFeatures.DocumentLevelNavigation {

    public enum CollectionFieldSubtype: String, Sendable, Hashable, Codable, CaseIterable {

        case text = "S"

        case date = "D"

        case number = "N"

        case fileName = "F"

        case description = "Desc"

        case modificationDate = "ModDate"

        case creationDate = "CreationDate"

        case size = "Size"

        case compressedSize = "CompressedSize"
    }
}
