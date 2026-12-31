public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS.BorderImageOutset {
    @frozen public enum OutsetValue: Hashable, CustomStringConvertible, W3C.CSS.LengthConvertible {

        case length(W3C.CSS.Length)

        case number(W3C.CSS.Number)
    }
}
