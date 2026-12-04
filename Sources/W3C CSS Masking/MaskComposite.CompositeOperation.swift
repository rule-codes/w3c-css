public import W3C_CSS_Shared
import W3C_CSS_Values

extension W3C.CSS.MaskComposite {
    public enum CompositeOperation: String, Sendable, Hashable {

        case add

        case subtract

        case intersect

        case exclude
    }
}
