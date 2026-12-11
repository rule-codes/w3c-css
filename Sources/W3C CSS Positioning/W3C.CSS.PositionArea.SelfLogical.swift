public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.PositionArea {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum SelfLogical: String, Sendable, Hashable {

        case selfBlockStart = "self-block-start"
        case center
        case selfBlockEnd = "self-block-end"
        case spanSelfBlockStart = "span-self-block-start"
        case spanSelfBlockEnd = "span-self-block-end"

        case selfInlineStart = "self-inline-start"
        case selfInlineEnd = "self-inline-end"
        case spanSelfInlineStart = "span-self-inline-start"
        case spanSelfInlineEnd = "span-self-inline-end"

        case spanAll = "span-all"
    }
}
