public import W3C_CSS
import W3C_CSS_Syntax

extension W3C.CSS.CounterStyle {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum System: String, Hashable, Sendable {

        case cyclic

        case numeric

        case alphabetic

        case symbolic

        case additive

        case fixed

        case extends
    }
}
