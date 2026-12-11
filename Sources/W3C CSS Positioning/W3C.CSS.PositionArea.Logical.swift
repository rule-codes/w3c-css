public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.PositionArea {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Logical: String, Sendable, Hashable {

        case blockStart = "block-start"
        case center
        case blockEnd = "block-end"
        case spanBlockStart = "span-block-start"
        case spanBlockEnd = "span-block-end"

        case inlineStart = "inline-start"
        case inlineEnd = "inline-end"
        case spanInlineStart = "span-inline-start"
        case spanInlineEnd = "span-inline-end"

        case spanAll = "span-all"
    }
}
