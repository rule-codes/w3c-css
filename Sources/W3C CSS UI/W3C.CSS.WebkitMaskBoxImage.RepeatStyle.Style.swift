public import W3C_CSS
import W3C_CSS_Images
import W3C_CSS_Values

extension W3C.CSS.WebkitMaskBoxImage.RepeatStyle {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Style: String, Sendable, Hashable {

        case stretch

        case `repeat`

        case round

        case space
    }
}
