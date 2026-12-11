public import W3C_CSS

extension W3C.CSS {
    @frozen public struct Variable<Value>: Sendable, Hashable {
        public let name: W3C.CSSOM.DashedIdent

        public init(_ name: W3C.CSSOM.DashedIdent) {
            self.name = name
        }
    }
}

extension W3C.CSS.Variable: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(W3C.CSSOM.DashedIdent(value))
    }
}

extension W3C.CSS.Variable {
    public var reference: W3C.CSS.Substitution {
        .init(name)
    }
}

extension W3C.CSS.Variable where Value: CustomStringConvertible {
    public func reference(fallback: Value) -> W3C.CSS.Substitution {
        .init(name, fallback: fallback.description)
    }

    public func callAsFunction(_ value: Value) -> W3C.CSS.Declaration {
        W3C.CSS.Declaration(name: .init(name), value: value.description)
    }
}

extension W3C.CSS.SubstitutionConvertible {
    public static func variable(_ variable: W3C.CSS.Variable<Self>) -> Self {
        .substitution(variable.reference)
    }
}

extension W3C.CSS.SubstitutionConvertible where Self: CustomStringConvertible {
    public static func variable(_ variable: W3C.CSS.Variable<Self>, fallback: Self) -> Self {
        .substitution(variable.reference(fallback: fallback))
    }
}
