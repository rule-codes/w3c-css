public import W3C_CSS_Shared

extension W3C.CSS.Rule.Property {
    /// Whether a registered custom property inherits by default: the `inherits` descriptor of `@property`.
    public enum Inheritance: Sendable, Hashable {

        case inherited

        case notInherited
    }
}
