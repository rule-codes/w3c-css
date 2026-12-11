public import W3C_CSS
import W3C_CSS_Syntax
import W3C_CSS_Values

extension W3C.CSS.PositionTry {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum SelfAlignment: String, Hashable, Sendable {

        case auto
        case normal
        case start
        case end
        case center
        case selfStart = "self-start"
        case selfEnd = "self-end"
        case flexStart = "flex-start"
        case flexEnd = "flex-end"

        case anchorCenter = "anchor-center"
    }
}
