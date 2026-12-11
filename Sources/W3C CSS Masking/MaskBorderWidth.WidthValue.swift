public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS.MaskBorderWidth {
    @frozen public enum WidthValue: Sendable, Hashable, CustomStringConvertible, W3C.CSS.LengthConvertible {

        case length(W3C.CSS.Length)

        case percentage(W3C.CSS.Percentage)

        case number(W3C.CSS.Number)

        case auto
    }
}
