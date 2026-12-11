public import W3C_CSS
public import W3C_CSS_Color
public import W3C_CSS_Values

extension W3C.CSS.WebkitTextStroke {
    @frozen public enum StrokeColor: Sendable, Hashable, CustomStringConvertible, W3C.CSS.ColorConvertible {

        case color(W3C.CSS.Color)

        case currentColor
    }
}
