import Formatter
public import W3C_CSS_Shared

/// A `<percentage>`: a literal, or the math function that computes it (CSS Values Level 4, section 5.5).
public enum Percentage: Sendable, Hashable {

    case literal(Double)

    case calculation(W3C.CSS.Calculation)

    public init(_ value: Double) {
        self = .literal(value)
    }

    public init(_ value: Int) {
        self = .literal(Double(value))
    }
}

extension Percentage: CalculationConvertible, SubstitutionConvertible {
    public static func calc(_ calculation: W3C.CSS.Calculation) -> Percentage {
        .calculation(calculation)
    }

    public static func substitution(_ substitution: W3C.CSS.Substitution) -> Percentage {
        .calculation(.substitution(substitution))
    }

    /// This percentage as a node of a calculation.
    var node: W3C.CSS.Calculation {
        switch self {
        case .literal: .percentage(self)
        case .calculation(let calculation): calculation
        }
    }
}

extension Percentage {

    public static let zero = Percentage(0)

    public static let half = Percentage(50)

    public static let full = Percentage(100)
}

extension Percentage: CustomStringConvertible {

    public var description: String {
        switch self {
        case .literal(let value): value.formatted(Formatter.Number()) + "%"
        case .calculation(let calculation): calculation.description
        }
    }
}

extension Percentage: ExpressibleByIntegerLiteral {

    public init(integerLiteral value: Int) {
        self.init(value)
    }
}

extension Percentage: ExpressibleByFloatLiteral {

    public init(floatLiteral value: Double) {
        self.init(value)
    }
}

extension Percentage {

    @_disfavoredOverload
    public static func + (lhs: Percentage, rhs: Percentage) -> Percentage {
        guard case .literal(let left) = lhs, case .literal(let right) = rhs else { return .calculation(.sum(lhs.node, rhs.node)) }
        return .literal(left + right)
    }

    @_disfavoredOverload
    public static func - (lhs: Percentage, rhs: Percentage) -> Percentage {
        guard case .literal(let left) = lhs, case .literal(let right) = rhs else { return .calculation(.difference(lhs.node, rhs.node)) }
        return .literal(left - right)
    }

    @_disfavoredOverload
    public static func * (lhs: Percentage, rhs: Double) -> Percentage {
        switch lhs {
        case .literal(let value): .literal(value * rhs)
        case .calculation(let calculation): .calculation(.product(calculation, .number(Number(rhs))))
        }
    }

    @_disfavoredOverload
    public static func / (lhs: Percentage, rhs: Double) -> Percentage {
        switch lhs {
        case .literal(let value): .literal(value / rhs)
        case .calculation(let calculation): .calculation(.quotient(calculation, .number(Number(rhs))))
        }
    }
}

extension Int {
    public var percentage: Percentage { .init(integerLiteral: self) }
    public var percent: Percentage { self.percentage }
}

extension Double {
    public var percentage: Percentage { .init(floatLiteral: self) }
    public var percent: Percentage { self.percentage }
}
