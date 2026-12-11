public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum TouchActionValue: String, Sendable, Hashable {

        case panX = "pan-x"

        case panLeft = "pan-left"

        case panRight = "pan-right"

        case panY = "pan-y"

        case panUp = "pan-up"

        case panDown = "pan-down"

        case pinchZoom = "pinch-zoom"
    }
}
