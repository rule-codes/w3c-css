public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum ScrollerValue: String, Sendable, Hashable, CaseIterable {

        case root

        case nearest

        case `self`
    }
}
