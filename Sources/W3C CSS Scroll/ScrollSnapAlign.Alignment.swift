public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.ScrollSnapAlign {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Alignment: String, Sendable {

        case none

        case start

        case end

        case center
    }
}
