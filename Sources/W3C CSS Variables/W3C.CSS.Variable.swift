public import W3C_CSS_Shared

extension W3C.CSS {
    /// A custom property, typed by the value it holds (CSS Custom Properties for Cascading Variables Level 1).
    public struct Variable<Value>: Sendable, Hashable {
        public let name: W3C.CSSOM.DashedIdent

        public init(_ name: W3C.CSSOM.DashedIdent) {
            self.name = name
        }
    }
}

extension W3C.CSS.Variable: ExpressibleByStringLiteral {
    /// A custom property named by its text, with or without the two leading dashes.
    public init(stringLiteral value: String) {
        self.init(W3C.CSSOM.DashedIdent(value))
    }
}

extension W3C.CSS.Variable {
    /// The `var()` reference to this custom property.
    public var reference: W3C.CSS.Substitution {
        .init(name)
    }
}

extension W3C.CSS.Variable where Value: CustomStringConvertible {
    /// The `var()` reference to this custom property, with the value to use where it is not set.
    public func reference(fallback: Value) -> W3C.CSS.Substitution {
        .init(name, fallback: fallback.description)
    }

    /// The declaration that sets this custom property.
    public func callAsFunction(_ value: Value) -> W3C.CSS.Declaration {
        W3C.CSS.Declaration(name: .init(name), value: value.description)
    }
}

extension W3C.CSS.SubstitutionConvertible {
    /// The value a custom property holds: `var(--name)`.
    public static func variable(_ variable: W3C.CSS.Variable<Self>) -> Self {
        .substitution(variable.reference)
    }
}

extension W3C.CSS.SubstitutionConvertible where Self: CustomStringConvertible {
    /// The value a custom property holds, or `fallback` where it is not set: `var(--name, fallback)`.
    public static func variable(_ variable: W3C.CSS.Variable<Self>, fallback: Self) -> Self {
        .substitution(variable.reference(fallback: fallback))
    }
}
