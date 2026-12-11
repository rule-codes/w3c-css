public import W3C_CSS

extension W3C.CSS.Anchor.Size {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Dimension: String, Sendable, Hashable, CaseIterable {
        case width
        case height
        case block
        case inline
        case selfBlock = "self-block"
        case selfInline = "self-inline"
    }
}
