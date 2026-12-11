public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.OverflowClipMargin {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum VisualBox: String, Sendable, Hashable {

        case contentBox = "content-box"

        case paddingBox = "padding-box"

        case borderBox = "border-box"
    }
}
