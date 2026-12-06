extension W3C.CSS {
    public protocol GlobalConvertible: SubstitutionConvertible {
        static func global(_ global: Global) -> Self
    }
}

extension W3C.CSS.GlobalConvertible {
    public init(_ global: W3C.CSS.Global) {
        self = .global(global)
    }

    public static func substitution(_ substitution: W3C.CSS.Substitution) -> Self {
        .global(.substitution(substitution))
    }
}

extension W3C.CSS.GlobalConvertible {

    public static var inherit: Self { .global(.inherit) }

    public static var initial: Self { .global(.initial) }

    public static var revert: Self { .global(.revert) }

    public static var revertLayer: Self { .global(.revertLayer) }

    public static var unset: Self { .global(.unset) }
}
