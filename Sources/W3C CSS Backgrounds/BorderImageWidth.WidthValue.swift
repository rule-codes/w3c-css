public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS.BorderImageWidth {
    @frozen public enum WidthValue: Sendable, Hashable, CustomStringConvertible, W3C.CSS.LengthPercentageConvertible {

        case lengthPercentage(W3C.CSS.LengthPercentage)

        case number(W3C.CSS.Number)

        case auto
    }
}
