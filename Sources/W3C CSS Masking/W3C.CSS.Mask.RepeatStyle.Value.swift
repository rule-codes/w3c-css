public import W3C_CSS
import W3C_CSS_Images
import W3C_CSS_Positioning
import W3C_CSS_Values

extension W3C.CSS.Mask.RepeatStyle {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Value: String, Sendable {
        case `repeat`
        case space
        case round
        case noRepeat = "no-repeat"
    }
}
