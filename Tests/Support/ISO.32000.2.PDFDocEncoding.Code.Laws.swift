import Byte_Test_Support
public import ISO_32000_2_Character_sets_and_encodings
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.PDFDocEncoding.Code {
    public enum Laws {}
}

extension ISO.`32000`.`2`.PDFDocEncoding.Code.Laws {
    public static func serialize<Value: ISO.`32000`.`2`.PDFDocEncoding.Code.Serializable>(_ value: Value) -> Bool
    where Value.Context == Void {
        var first: [Byte] = []
        Value.serialize(pdfDoc: value, into: &first)
        do throws(Value.Error) {
            var second: [Byte] = []
            Value.serialize(pdfDoc: try Value(pdfDoc: first), into: &second)
            return first == second
        } catch {
            return false
        }
    }

    public static func raw<Value: ISO.`32000`.`2`.PDFDocEncoding.Code.RawRepresentable>(_ value: Value) -> Bool
    where Value.RawValue: Equatable {
        Value(rawValue: value.rawValue)?.rawValue == value.rawValue
    }
}
