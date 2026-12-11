public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS.Inset {
    @frozen public enum Value: Hashable, Sendable, W3C.CSS.LengthPercentageConvertible {

        case auto

        case lengthPercentage(W3C.CSS.LengthPercentage)
    }
}
