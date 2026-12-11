public import W3C_CSS
public import W3C_CSS_Images
import W3C_CSS_Values

extension W3C.CSS.MaskBorder {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Source: Sendable, Hashable {

        case none

        case url(W3C.CSSOM.Url)

        case gradient(W3C.CSS.Gradient)
    }
}
