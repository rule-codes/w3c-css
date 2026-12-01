import Formatter
import IEEE_754
public import W3C_CSS_Shared

/// A `<number>`: a literal, or the math function that computes it (CSS Values Level 4, section 5.2).
public enum Number: Sendable, Hashable {

    case literal(Double)

    case calculation(W3C.CSS.Calculation)

    public init(_ value: Double) {
        self = .literal(value)
    }

    public init(_ value: Int) {
        self = .literal(Double(value))
    }
}

extension Number: CalculationConvertible, SubstitutionConvertible {
    public static func calc(_ calculation: W3C.CSS.Calculation) -> Number {
        .calculation(calculation)
    }

    public static func substitution(_ substitution: W3C.CSS.Substitution) -> Number {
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
        _ lhs: Number,
        _ rhs: Number,
        _ literal: (Double, Double) -> Double,
        _ node: (W3C.CSS.Calculation, W3C.CSS.Calculation) -> W3C.CSS.Calculation
    ) -> Number {
        guard case .literal(let left) = lhs, case .literal(let right) = rhs else { return .calculation(node(lhs.node, rhs.node)) }
        return .literal(literal(left, right))
    }
}

extension Number {

    public static let zero = Number(0)

    public static let one = Number(1)
}

extension Number: ExpressibleByIntegerLiteral, ExpressibleByFloatLiteral {

    public init(integerLiteral value: Int) {
        self.init(value)
    }

    public init(floatLiteral value: Double) {
        self.init(value)
    }
}

extension Number {

    @_disfavoredOverload
    public static func + (lhs: Number, rhs: Number) -> Number {
        return combined(lhs, rhs, +, W3C.CSS.Calculation.sum)
    }

    @_disfavoredOverload
    public static func - (lhs: Number, rhs: Number) -> Number {
        return combined(lhs, rhs, -, W3C.CSS.Calculation.difference)
    }

    @_disfavoredOverload
    public static func * (lhs: Number, rhs: Number) -> Number {
        return combined(lhs, rhs, *, W3C.CSS.Calculation.product)
    }

    @_disfavoredOverload
    public static func / (lhs: Number, rhs: Number) -> Number {
        return combined(lhs, rhs, /, W3C.CSS.Calculation.quotient)
    }

    @_disfavoredOverload
    public static prefix func - (operand: Number) -> Number {
        return combined(Number(-1), operand, *, W3C.CSS.Calculation.product)
    }
}

extension Number: CustomStringConvertible {

    public var description: String {
        switch self {
        case .literal(let value): value.formatted(Formatter.Number())
        case .calculation(let calculation): calculation.description
        }
    }
}
