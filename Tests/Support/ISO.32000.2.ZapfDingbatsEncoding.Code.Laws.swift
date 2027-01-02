import Byte_Test_Support
public import ISO_32000_2_Character_sets_and_encodings
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.ZapfDingbatsEncoding.Code {
    public enum Laws {}
}

extension ISO.`32000`.`2`.ZapfDingbatsEncoding.Code.Laws {
    public static func serialize<Value: ISO.`32000`.`2`.ZapfDingbatsEncoding.Code.Serializable>(_ value: Value) -> Bool
    where Value.Context == Void {
        var first: [Byte] = []
        Value.serialize(zapfDingbats: value, into: &first)
        do throws(Value.Error) {
            var second: [Byte] = []
            Value.serialize(zapfDingbats: try Value(zapfDingbats: first), into: &second)
            return first == second
        } catch {
            return false
        }
    }

    public static func raw<Value: ISO.`32000`.`2`.ZapfDingbatsEncoding.Code.RawRepresentable>(_ value: Value) -> Bool
    where Value.RawValue: Equatable {
        Value(rawValue: value.rawValue)?.rawValue == value.rawValue
    }
}
