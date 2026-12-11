public import W3C
public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS.Gradient.RadialOptions {
    @frozen public enum Size: Sendable, Hashable {

        case keyword(Keyword)

        case explicit(radius: W3C.CSS.LengthPercentage)

        case elliptical(radiusX: W3C.CSS.LengthPercentage, radiusY: W3C.CSS.LengthPercentage)
    }
}
