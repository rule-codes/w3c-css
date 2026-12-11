public import W3C_CSS
import W3C_CSS_Positioning
public import W3C_CSS_Values

extension W3C.CSS.ObjectPosition {
    @frozen public enum Value: Sendable, Hashable, W3C.CSS.LengthPercentageConvertible {

        case keyword(W3C.CSS.Position.Keyword)

        case lengthPercentage(W3C.CSS.LengthPercentage)
    }
}
