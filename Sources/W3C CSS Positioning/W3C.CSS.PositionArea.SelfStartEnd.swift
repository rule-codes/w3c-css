public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.PositionArea {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum SelfStartEnd: String, Sendable, Hashable {
        case selfStart = "self-start"
        case center
        case selfEnd = "self-end"
        case spanSelfStart = "span-self-start"
        case spanSelfEnd = "span-self-end"
        case spanAll = "span-all"
    }
}
