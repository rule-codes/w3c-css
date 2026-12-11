public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.ScrollSnapType {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Strictness: String, Sendable {

        case mandatory

        case proximity
    }
}
