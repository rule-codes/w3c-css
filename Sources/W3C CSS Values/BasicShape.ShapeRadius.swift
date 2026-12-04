public import W3C_CSS_Shared

extension W3C.CSS.BasicShape {
    public enum ShapeRadius: Sendable, Hashable, W3C.CSS.LengthPercentageConvertible {
        case lengthPercentage(W3C.CSS.LengthPercentage)

        case closestSide

        case farthestSide
    }
}
