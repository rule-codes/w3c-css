public import W3C_CSS
import W3C_CSS_Images
import W3C_CSS_Positioning
import W3C_CSS_Values

extension W3C.CSS.Mask.Position {
    @frozen public enum Horizontal: String, Sendable {
        case left
        case center
        case right
    }
}
