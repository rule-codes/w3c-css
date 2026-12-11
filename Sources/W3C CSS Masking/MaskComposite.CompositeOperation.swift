public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.MaskComposite {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum CompositeOperation: String, Sendable, Hashable {

        case add

        case subtract

        case intersect

        case exclude
    }
}
