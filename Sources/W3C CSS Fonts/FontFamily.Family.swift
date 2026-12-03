public import W3C_CSS_Shared
public import W3C_CSS_Variables

extension FontFamily {
    public enum Family: Sendable, Hashable, CustomStringConvertible {

        case specific(String)

        case generic(GenericFamily)

        case multiple([Family])

        /// A custom property in place of a family or of the whole list.
        case substitution(W3C.CSS.Substitution)
    }
}

extension FontFamily.Family {
    /// The families a custom property holds: `var(--name)`.
    public static func variable(_ variable: W3C.CSS.Variable<FontFamily>) -> Self {
        .substitution(variable.reference)
    }
}
