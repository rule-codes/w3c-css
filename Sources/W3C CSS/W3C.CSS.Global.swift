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

extension W3C.CSS.Global: Binary.Serializable {
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ global: borrowing Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        switch global {
        case .inherit: W3C.CSS.Serialization.append("inherit", into: &buffer)
        case .initial: W3C.CSS.Serialization.append("initial", into: &buffer)
        case .revert: W3C.CSS.Serialization.append("revert", into: &buffer)
        case .revertLayer: W3C.CSS.Serialization.append("revert-layer", into: &buffer)
        case .unset: W3C.CSS.Serialization.append("unset", into: &buffer)
        case .substitution(let substitution): W3C.CSS.Substitution.serialize(substitution, into: &buffer)
        }
    }
}

extension W3C.CSS.Global: CustomStringConvertible {
    /// A keyword is a literal, which makes no allocation; the text written through a buffer would make one.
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
