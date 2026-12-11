public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.PositionArea {
    @frozen public enum StartEnd: String, Sendable, Hashable {
        case start
        case center
        case end
        case spanStart = "span-start"
        case spanEnd = "span-end"
        case spanAll = "span-all"
    }
}
