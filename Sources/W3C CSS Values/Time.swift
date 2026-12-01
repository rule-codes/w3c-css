import Formatter
public import W3C_CSS_Shared
public import W3C_CSS_Variables

/// A `<time>`: seconds, milliseconds, or the math function that computes it (CSS Values Level 4, section 7.2).
public enum Time: Sendable {

    case s(Double)

    case ms(Double)

    case calculation(W3C.CSS.Calculation)
}

extension Time: CalculationConvertible, SubstitutionConvertible {
    public static func calc(_ calculation: W3C.CSS.Calculation) -> Time {
        .calculation(calculation)
    }

    public static func substitution(_ substitution: W3C.CSS.Substitution) -> Time {
        .calculation(.substitution(substitution))
    }

    /// This time as a node of a calculation.
    var node: W3C.CSS.Calculation {
        switch self {
        case .s, .ms: .time(self)
        case .calculation(let calculation): calculation
        }
    }
}

extension Time {

    public static let zero = Time.s(0)

    public static let oneSecond = Time.s(1)

    public static let halfSecond = Time.s(0.5)
}

extension Time: CustomStringConvertible {

    public var description: String {
        switch self {
        case .s(let value): value.formatted(Formatter.Number()) + "s"
        case .ms(let value): value.formatted(Formatter.Number()) + "ms"
        case .calculation(let calculation): calculation.description
        }
    }
}

extension Time {

    /// Two literal times of one unit combined by arithmetic; any other pair by one more node of a calculation.
    private static func combined(
        _ lhs: Time,
        _ rhs: Time,
        _ literal: (Double, Double) -> Double,
        _ node: (W3C.CSS.Calculation, W3C.CSS.Calculation) -> W3C.CSS.Calculation
    ) -> Time {
        switch (lhs, rhs) {
        case (.s(let left), .s(let right)): .s(literal(left, right))
        case (.ms(let left), .ms(let right)): .ms(literal(left, right))
        case (.s(let left), .ms(let right)): .s(literal(left, right / 1000))
        case (.ms(let left), .s(let right)): .ms(literal(left, right * 1000))
        default: .calculation(node(lhs.node, rhs.node))
        }
    }

    public static func + (lhs: Time, rhs: Time) -> Time {
        combined(lhs, rhs, +, W3C.CSS.Calculation.sum)
    }

    public static func - (lhs: Time, rhs: Time) -> Time {
        combined(lhs, rhs, -, W3C.CSS.Calculation.difference)
    }

    @_disfavoredOverload
    public static func * (lhs: Time, rhs: Double) -> Time {
        switch lhs {
        case .s(let value): .s(value * rhs)
        case .ms(let value): .ms(value * rhs)
        case .calculation(let calculation): .calculation(.product(calculation, .number(Number(rhs))))
        }
    }

    @_disfavoredOverload
    public static func / (lhs: Time, rhs: Double) -> Time {
        switch lhs {
        case .s(let value): .s(value / rhs)
        case .ms(let value): .ms(value / rhs)
        case .calculation(let calculation): .calculation(.quotient(calculation, .number(Number(rhs))))
        }
    }

    @_disfavoredOverload
    public static prefix func - (time: Time) -> Time {
        time * -1
    }
}

extension Time: ExpressibleByIntegerLiteral {

    public init(integerLiteral value: Int) {
        self = .s(Double(value))
    }
}

extension Time: ExpressibleByFloatLiteral {

    public init(floatLiteral value: Double) {
        self = .s(value)
    }
}

extension Time: Hashable {

    /// The literal time in seconds; nil where the time is a calculation.
    private var seconds: Double? {
        switch self {
        case .s(let value): value
        case .ms(let value): value / 1000
        case .calculation: nil
        }
    }

    /// Two literal times are equal where they last as long, whatever their units.
    public static func == (lhs: Time, rhs: Time) -> Bool {
        switch (lhs, rhs) {
        case (.calculation(let left), .calculation(let right)): left == right
        default: lhs.seconds != nil && lhs.seconds == rhs.seconds
        }
    }

    public func hash(into hasher: inout Hasher) {
        switch self {
        case .calculation(let calculation): hasher.combine(calculation)
        case .s, .ms: hasher.combine(seconds)
        }
    }
}
