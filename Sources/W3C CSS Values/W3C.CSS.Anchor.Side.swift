public import W3C_CSS_Shared

extension W3C.CSS.Anchor {
    public enum Side: Sendable, Hashable {
        case inside
        case outside
        case top
        case left
        case right
        case bottom
        case start
        case end
        case selfStart
        case selfEnd
        case center
        case percentage(W3C.CSS.Percentage)
    }
}
