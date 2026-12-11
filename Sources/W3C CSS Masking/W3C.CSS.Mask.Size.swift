public import W3C_CSS
import W3C_CSS_Images
import W3C_CSS_Positioning
public import W3C_CSS_Values

extension W3C.CSS.Mask {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Size: Sendable, Hashable {

        case dimensions(W3C.CSS.LengthPercentage, W3C.CSS.LengthPercentage)

        case cover

        case contain

        case auto
    }
}
