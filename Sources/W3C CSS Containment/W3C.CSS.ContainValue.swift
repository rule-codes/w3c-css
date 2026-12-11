public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum ContainValue: Sendable, Hashable, CustomStringConvertible {

        case size

        case inlineSize

        case layout

        case style

        case paint
    }
}
