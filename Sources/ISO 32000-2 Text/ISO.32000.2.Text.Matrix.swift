import Byte
public import ISO_32000_2_Terms_and_definitions
import Product_Macro

extension ISO.`32000`.`2`.Text {

    @Memberwise
    public struct Matrix: Sendable, Hashable {

        public var a: Double = 1

        public var b: Double = 0

        public var c: Double = 0

        public var d: Double = 1

        public var e: Double = 0

        public var f: Double = 0
    }
}

extension ISO.`32000`.`2`.Text.Matrix {

    public static let identity = Self()

    public static func translation(tx: Double, ty: Double) -> Self {
        Self(a: 1, b: 0, c: 0, d: 1, e: tx, f: ty)
    }

    public static func scaling(sx: Double, sy: Double) -> Self {
        Self(a: sx, b: 0, c: 0, d: sy, e: 0, f: 0)
    }

    public static func concatenating(_ lhs: Self, _ rhs: Self) -> Self {
        Self(
            a: lhs.a * rhs.a + lhs.b * rhs.c,
            b: lhs.a * rhs.b + lhs.b * rhs.d,
            c: lhs.c * rhs.a + lhs.d * rhs.c,
            d: lhs.c * rhs.b + lhs.d * rhs.d,
            e: lhs.e * rhs.a + lhs.f * rhs.c + rhs.e,
            f: lhs.e * rhs.b + lhs.f * rhs.d + rhs.f
        )
    }

    public static func td(tx: Double, ty: Double, lineMatrix: Self) -> Self {
        .concatenating(.translation(tx: tx, ty: ty), lineMatrix)
    }

    public static func rendering(
        textMatrix: Self,
        fontSize: Double,
        horizontalScaling: Double,
        rise: Double,
        ctm: Self
    ) -> Self {
        let th = horizontalScaling / 100.0

        let fontMatrix = Self(
            a: fontSize * th,
            b: 0,
            c: 0,
            d: fontSize,
            e: 0,
            f: rise
        )

        return .concatenating(.concatenating(fontMatrix, textMatrix), ctm)
    }
}
