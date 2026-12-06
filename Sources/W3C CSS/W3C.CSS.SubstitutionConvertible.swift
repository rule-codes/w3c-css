extension W3C.CSS {
    /// A value that a `var()` reference can stand in place of.
    public protocol SubstitutionConvertible {
        static func substitution(_ substitution: W3C.CSS.Substitution) -> Self
    }
}
