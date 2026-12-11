public import W3C_CSS

extension W3C.CSS.BasicShape {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum ShapeRadius: Sendable, Hashable, W3C.CSS.LengthPercentageConvertible {
        case lengthPercentage(W3C.CSS.LengthPercentage)

        case closestSide

        case farthestSide
    }
}
