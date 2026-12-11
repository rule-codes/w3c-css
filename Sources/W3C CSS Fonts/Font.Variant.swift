public import W3C_CSS
import W3C_CSS_Text
import W3C_CSS_Values

extension W3C.CSS.Font {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Variant: String, Sendable, Hashable {

        case normal

        case smallCaps = "small-caps"
    }
}
