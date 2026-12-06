public import W3C_CSS

extension W3C.CSS.ColorScheme {
    /// Whether the user agent may override the color schemes: the `only` keyword forbids it.
    public enum Override: Sendable, Hashable {

        case allowed

        case forbidden
    }
}
