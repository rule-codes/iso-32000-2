import Geometry
import IEC
import IEC_61966
import IEC_61966_2_1
import ISO_32000_2_Graphics
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.InteractiveFeatures.DocumentLevelNavigation {

    public struct CollectionSort: Sendable {

        public var fields: [String]

        public var ascending: [Bool]

        public init(fields: [String], ascending: [Bool] = [true]) {
            self.fields = fields
            self.ascending = ascending
        }
    }
}

extension ISO.`32000`.`2`.InteractiveFeatures.DocumentLevelNavigation.CollectionSort: Swift.Equatable {}
extension ISO.`32000`.`2`.InteractiveFeatures.DocumentLevelNavigation.CollectionSort: Swift.Hashable {}
