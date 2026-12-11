public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.BorderImageRepeat {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum RepeatStyle: String, Sendable, Hashable {

        case stretch

        case `repeat`

        case round

        case space
    }
}
