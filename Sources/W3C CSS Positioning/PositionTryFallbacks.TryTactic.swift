public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.PositionTryFallbacks {
    @frozen public enum TryTactic: String, Sendable, Hashable {

        case flipBlock = "flip-block"

        case flipInline = "flip-inline"

        case flipStart = "flip-start"
    }
}
