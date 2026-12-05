public import W3C_CSS_Shared

extension W3C.CSS {
    /// An `<integer>`: a literal, or the math function that computes it (CSS Values Level 4, section 5.1).
    public enum Integer: Sendable, Hashable {

        case literal(Int)

        case calculation(W3C.CSS.Calculation)

        public init(_ value: some BinaryInteger) {
            self = .literal(Int(value))
        }
    }
}

extension W3C.CSS.Integer: W3C.CSS.CalculationConvertible, W3C.CSS.SubstitutionConvertible {
    public static func calc(_ calculation: W3C.CSS.Calculation) -> W3C.CSS.Integer {
        .calculation(calculation)
    }

    public static func substitution(_ substitution: W3C.CSS.Substitution) -> W3C.CSS.Integer {
        .calculation(.substitution(substitution))
    }

    /// This integer as a node of a calculation.
    var node: W3C.CSS.Calculation {
        switch self {
        case .literal(let value): .number(W3C.CSS.Number(value))
        case .calculation(let calculation): calculation
        }
    }
}

extension W3C.CSS.Integer {

    public static let zero = W3C.CSS.Integer(0)

    public static let one = W3C.CSS.Integer(1)
}

extension W3C.CSS.Integer: CustomStringConvertible {

    public var description: String {
        switch self {
        case .literal(let value): "\(value)"
        case .calculation(let calculation): calculation.description
        }
    }
}

extension W3C.CSS.Integer: ExpressibleByIntegerLiteral {

    public init(integerLiteral value: Int) {
        self.init(value)
    }
}

extension W3C.CSS.Integer {

    public static func + (lhs: W3C.CSS.Integer, rhs: W3C.CSS.Integer) -> W3C.CSS.Integer {
        guard case .literal(let left) = lhs, case .literal(let right) = rhs else { return .calculation(.sum(lhs.node, rhs.node)) }
        return .literal(left + right)
    }

    public static func - (lhs: W3C.CSS.Integer, rhs: W3C.CSS.Integer) -> W3C.CSS.Integer {
        guard case .literal(let left) = lhs, case .literal(let right) = rhs else { return .calculation(.difference(lhs.node, rhs.node)) }
        return .literal(left - right)
    }

    public static prefix func - (operand: W3C.CSS.Integer) -> W3C.CSS.Integer {
        switch operand {
        case .literal(let value): .literal(-value)
        case .calculation(let calculation): .calculation(.product(.number(-1), calculation))
        }
    }
}
