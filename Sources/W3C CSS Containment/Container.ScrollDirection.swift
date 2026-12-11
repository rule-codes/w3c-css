public import W3C_CSS
import W3C_CSS_Syntax
import W3C_CSS_Values

extension W3C.CSS.Container {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum ScrollDirection: String, Hashable, Sendable {
        case none
        case top
        case right
        case bottom
        case left
        case x
        case y
        case blockStart = "block-start"
        case blockEnd = "block-end"
        case inlineStart = "inline-start"
        case inlineEnd = "inline-end"
        case block
        case inline
        case both
    }
}
