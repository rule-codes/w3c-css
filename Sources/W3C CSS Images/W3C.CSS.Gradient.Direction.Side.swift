public import W3C
public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.Gradient.Direction {
    @frozen public enum Side: String, Sendable, Hashable, CaseIterable {

        case top

        case right

        case bottom

        case left

        case topRight = "top right"

        case bottomRight = "bottom right"

        case bottomLeft = "bottom left"

        case topLeft = "top left"
    }
}
