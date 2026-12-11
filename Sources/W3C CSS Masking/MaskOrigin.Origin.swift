public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.MaskOrigin {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Origin: String, Sendable, Hashable {

        case borderBox = "border-box"

        case paddingBox = "padding-box"

        case contentBox = "content-box"

        case fillBox = "fill-box"

        case strokeBox = "stroke-box"

        case viewBox = "view-box"
    }
}
