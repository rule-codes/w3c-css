public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.OverscrollBehavior {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Value: String, Sendable, Hashable {

        case auto

        case contain

        case none
    }
}
