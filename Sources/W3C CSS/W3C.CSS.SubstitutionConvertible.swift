extension W3C.CSS {
    public protocol SubstitutionConvertible {
        static func substitution(_ substitution: W3C.CSS.Substitution) -> Self
    }
}
