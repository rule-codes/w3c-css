public import W3C_CSS

extension W3C.CSS.BasicShape {
    @frozen public enum ShapeRadius: Sendable, Hashable, W3C.CSS.LengthPercentageConvertible {
        case lengthPercentage(W3C.CSS.LengthPercentage)

        case closestSide

        case farthestSide
    }
}
