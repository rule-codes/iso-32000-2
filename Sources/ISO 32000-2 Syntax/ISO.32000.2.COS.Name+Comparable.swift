public import ISO
public import ISO_32000_2

extension ISO.`32000`.`2`.COS.Name: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}
