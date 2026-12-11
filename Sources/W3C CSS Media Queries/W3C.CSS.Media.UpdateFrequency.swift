public import W3C_CSS
import W3C_CSS_Syntax
import W3C_CSS_Values

extension W3C.CSS.Media {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum UpdateFrequency: String, Hashable, Sendable {
        case none
        case slow
        case fast
    }
}
