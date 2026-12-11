public import W3C_CSS
public import W3C_CSS_Variables

extension W3C.CSS.FontFamily {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Family: Sendable, Hashable, CustomStringConvertible {

        case specific(String)

        case generic(W3C.CSS.GenericFamily)

        case multiple([Family])

        case substitution(W3C.CSS.Substitution)
    }
}

extension W3C.CSS.FontFamily.Family {
    public static func variable(_ variable: W3C.CSS.Variable<W3C.CSS.FontFamily>) -> Self {
        .substitution(variable.reference)
    }
}
