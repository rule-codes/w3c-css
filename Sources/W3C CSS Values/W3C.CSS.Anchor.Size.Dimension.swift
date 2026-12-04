public import W3C_CSS_Shared

extension W3C.CSS.Anchor.Size {
    public enum Dimension: String, Sendable, Hashable, CaseIterable {
        case width
        case height
        case block
        case inline
        case selfBlock = "self-block"
        case selfInline = "self-inline"
    }
}
