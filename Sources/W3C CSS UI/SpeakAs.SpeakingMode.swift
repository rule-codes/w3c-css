public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.SpeakAs {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum SpeakingMode: Sendable, Hashable, CustomStringConvertible {

        case normal

        case spellOut
    }
}
