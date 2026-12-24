import Geometry
import IEC
import IEC_61966
import IEC_61966_2_1
import ISO_32000_2_Graphics
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.InteractiveFeatures.DocumentLevelNavigation {

    public struct Collection: Sendable {

        public var view: CollectionView

        public var initialDocument: String?

        public var sort: CollectionSort?

        public init(
            view: CollectionView = .details,
            initialDocument: String? = nil,
            sort: CollectionSort? = nil
        ) {
            self.view = view
            self.initialDocument = initialDocument
            self.sort = sort
        }
    }
}

extension ISO.`32000`.`2`.InteractiveFeatures.DocumentLevelNavigation.Collection: Swift.Equatable {}
extension ISO.`32000`.`2`.InteractiveFeatures.DocumentLevelNavigation.Collection: Swift.Hashable {}
