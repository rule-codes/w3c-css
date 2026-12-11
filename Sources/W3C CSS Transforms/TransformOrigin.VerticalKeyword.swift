public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.TransformOrigin {
    @frozen public enum VerticalKeyword: Sendable, Hashable, CustomStringConvertible {

        case top

        case center

        case bottom
    }
}
