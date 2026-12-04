public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS.PositionArea {
    public enum AreaKeyword: String, Sendable, Hashable {

        case top
        case bottom
        case left
        case right

        case blockStart = "block-start"
        case blockEnd = "block-end"
        case inlineStart = "inline-start"
        case inlineEnd = "inline-end"

        case selfBlockStart = "self-block-start"
        case selfBlockEnd = "self-block-end"
        case selfInlineStart = "self-inline-start"
        case selfInlineEnd = "self-inline-end"

        case start
        case end
        case selfStart = "self-start"
        case selfEnd = "self-end"

        case center

        case spanAll = "span-all"
    }
}
