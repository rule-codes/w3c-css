public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.PositionArea {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum StartEnd: String, Sendable, Hashable {
        case start
        case center
        case end
        case spanStart = "span-start"
        case spanEnd = "span-end"
        case spanAll = "span-all"
    }
}
