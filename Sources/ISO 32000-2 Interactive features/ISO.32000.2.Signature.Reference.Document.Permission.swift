import Byte
import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Signature.Reference.Document {

    public enum Permission: Int, Sendable, Hashable, Codable, CaseIterable {

        case noChanges = 1

        case formFillingAndSigning = 2

        case formFillingSigningAndAnnotations = 3
    }
}
