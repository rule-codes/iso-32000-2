import Byte_Test_Support
public import ISO_32000_2_Character_sets_and_encodings
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.SymbolEncoding.Code {
    public enum Laws {}
}

extension ISO.`32000`.`2`.SymbolEncoding.Code.Laws {
    public static func serialize<Value: ISO.`32000`.`2`.SymbolEncoding.Code.Serializable>(_ value: Value) -> Bool
    where Value.Context == Void {
        var first: [Byte] = []
        Value.serialize(symbol: value, into: &first)
        do throws(Value.Error) {
            var second: [Byte] = []
            Value.serialize(symbol: try Value(symbol: first), into: &second)
            return first == second
        } catch {
            return false
        }
    }

    public static func raw<Value: ISO.`32000`.`2`.SymbolEncoding.Code.RawRepresentable>(_ value: Value) -> Bool
    where Value.RawValue: Equatable {
        Value(rawValue: value.rawValue)?.rawValue == value.rawValue
    }
}
