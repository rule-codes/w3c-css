public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.TransformOrigin {
    @frozen public enum HorizontalKeyword: Sendable, Hashable, CustomStringConvertible {

        case left

        case center

        case right
    }
}
