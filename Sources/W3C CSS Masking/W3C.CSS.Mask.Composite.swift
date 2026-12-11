public import W3C_CSS
import W3C_CSS_Images
import W3C_CSS_Positioning
import W3C_CSS_Values

extension W3C.CSS.Mask {
    @frozen public enum Composite: String, Sendable, Hashable {

        case add

        case subtract

        case intersect

        case exclude
    }
}
