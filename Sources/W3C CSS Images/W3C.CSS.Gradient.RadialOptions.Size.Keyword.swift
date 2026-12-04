public import W3C
public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS.Gradient.RadialOptions.Size {
    public enum Keyword: String, Sendable, Hashable {

        case closestSide = "closest-side"

        case closestCorner = "closest-corner"

        case farthestSide = "farthest-side"

        case farthestCorner = "farthest-corner"
    }
}
