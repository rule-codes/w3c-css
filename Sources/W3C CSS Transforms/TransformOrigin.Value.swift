public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS.TransformOrigin {
    @frozen public enum Value: Sendable, Hashable, W3C.CSS.LengthPercentageConvertible {

        case horizontalKeyword(HorizontalKeyword)

        case verticalKeyword(VerticalKeyword)

        case lengthPercentage(W3C.CSS.LengthPercentage)
    }
}
