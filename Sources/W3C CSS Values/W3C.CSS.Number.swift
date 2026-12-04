import Formatter
import IEEE_754
public import W3C_CSS_Shared

extension W3C.CSS {
    /// A `<number>`: a literal, or the math function that computes it (CSS Values Level 4, section 5.2).
    public enum Number: Sendable, Hashable {

        case literal(Double)

        case calculation(W3C.CSS.Calculation)

        public init(_ value: Double) {
            self = .literal(value)
        }

        public init(_ value: some BinaryInteger) {
            self = .literal(Double(value))
        }
    }
}

extension W3C.CSS.Number: W3C.CSS.CalculationConvertible, W3C.CSS.SubstitutionConvertible {
    public static func calc(_ calculation: W3C.CSS.Calculation) -> W3C.CSS.Number {
        .calculation(calculation)
    }

    public static func substitution(_ substitution: W3C.CSS.Substitution) -> W3C.CSS.Number {
        .calculation(.substitution(substitution))
    }

    /// This number as a node of a calculation.
    var node: W3C.CSS.Calculation {
        switch self {
        case .literal: .number(self)
        case .calculation(let calculation): calculation
        }
    }

    /// Two numbers combined: literals by arithmetic, and a calculation by one more node of its tree.
    static func combined(
        _ lhs: W3C.CSS.Number,
        _ rhs: W3C.CSS.Number,
        _ literal: (Double, Double) -> Double,
        node: (W3C.CSS.Calculation, W3C.CSS.Calculation) -> W3C.CSS.Calculation
    ) -> W3C.CSS.Number {
        guard case .literal(let left) = lhs, case .literal(let right) = rhs else { return .calculation(node(lhs.node, rhs.node)) }
        return .literal(literal(left, right))
    }
}

extension W3C.CSS.Number {

    public static let zero = W3C.CSS.Number(0)

    public static let one = W3C.CSS.Number(1)
}

extension W3C.CSS.Number: ExpressibleByIntegerLiteral, ExpressibleByFloatLiteral {

    public init(integerLiteral value: Int) {
        self.init(value)
    }

    public init(floatLiteral value: Double) {
        self.init(value)
    }
}

extension W3C.CSS.Number {

    @_disfavoredOverload
    public static func + (lhs: W3C.CSS.Number, rhs: W3C.CSS.Number) -> W3C.CSS.Number {
        return combined(lhs, rhs, +, node: W3C.CSS.Calculation.sum)
    }

    @_disfavoredOverload
    public static func - (lhs: W3C.CSS.Number, rhs: W3C.CSS.Number) -> W3C.CSS.Number {
        return combined(lhs, rhs, -, node: W3C.CSS.Calculation.difference)
    }

    @_disfavoredOverload
    public static func * (lhs: W3C.CSS.Number, rhs: W3C.CSS.Number) -> W3C.CSS.Number {
        return combined(lhs, rhs, *, node: W3C.CSS.Calculation.product)
    }

    @_disfavoredOverload
    public static func / (lhs: W3C.CSS.Number, rhs: W3C.CSS.Number) -> W3C.CSS.Number {
        return combined(lhs, rhs, /, node: W3C.CSS.Calculation.quotient)
    }

    @_disfavoredOverload
    public static prefix func - (operand: W3C.CSS.Number) -> W3C.CSS.Number {
        return combined(W3C.CSS.Number(-1), operand, *, node: W3C.CSS.Calculation.product)
    }
}

extension W3C.CSS.Number: CustomStringConvertible {

    public var description: String {
        switch self {
        case .literal(let value): value.formatted(Formatter.Number())
        case .calculation(let calculation): calculation.description
        }
    }
}
