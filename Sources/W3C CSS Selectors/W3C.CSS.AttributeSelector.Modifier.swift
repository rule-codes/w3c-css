public import W3C_CSS

extension W3C.CSS.AttributeSelector {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Modifier: String, Sendable, Hashable {
        case insensitive = "i"
        case sensitive = "s"
    }
}

extension W3C.CSS.AttributeSelector.Modifier: CustomStringConvertible {
    public var description: String { rawValue }
}
