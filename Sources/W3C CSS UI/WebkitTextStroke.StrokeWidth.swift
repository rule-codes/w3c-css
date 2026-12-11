public import W3C_CSS
import W3C_CSS_Color
public import W3C_CSS_Values

extension W3C.CSS.WebkitTextStroke {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum StrokeWidth: Sendable, Hashable, CustomStringConvertible {

        case thin

        case medium

        case thick

        case length(W3C.CSS.Length)
    }
}
