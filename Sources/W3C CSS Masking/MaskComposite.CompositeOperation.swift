public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.MaskComposite {
    @frozen public enum CompositeOperation: String, Sendable, Hashable {

        case add

        case subtract

        case intersect

        case exclude
    }
}
