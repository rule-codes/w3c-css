extension W3C.CSS {
    /// A value every property accepts, whatever its own grammar: a CSS-wide keyword
    /// (CSS Cascading and Inheritance Level 4, section 7.3) or a `var()` reference in place of the
    /// whole value (CSS Custom Properties for Cascading Variables Level 1, section 3).
    public enum Global: Sendable, Hashable {

        case inherit

        case initial

        case revert

        case revertLayer

        case unset

        case substitution(W3C.CSS.Substitution)
    }
}

extension W3C.CSS.Global {
    /// The CSS-wide keywords.
    public static let keywords: [W3C.CSS.Global] = [.inherit, .initial, .revert, .revertLayer, .unset]
}

extension W3C.CSS.Global: CustomStringConvertible {
    public var description: String {
        switch self {
        case .inherit: "inherit"
        case .initial: "initial"
        case .revert: "revert"
        case .revertLayer: "revert-layer"
        case .unset: "unset"
        case .substitution(let substitution): substitution.description
        }
    }
}
