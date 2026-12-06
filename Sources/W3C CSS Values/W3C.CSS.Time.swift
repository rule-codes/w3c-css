public import W3C_CSS_Shared
import W3C_CSS_Variables

extension W3C.CSS {
    /// A `<time>`: seconds, milliseconds, or the math function that computes it (CSS Values Level 4, section 7.2).
    public enum Time: Sendable {

        case s(Double)

        case ms(Double)

        case calculation(W3C.CSS.Calculation)
    }
}

extension W3C.CSS.Time: W3C.CSS.CalculationConvertible, W3C.CSS.SubstitutionConvertible {
    public static func calc(_ calculation: W3C.CSS.Calculation) -> W3C.CSS.Time {
        .calculation(calculation)
    }

    public static func substitution(_ substitution: W3C.CSS.Substitution) -> W3C.CSS.Time {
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

extension W3C.CSS.Time {

    public static let zero = W3C.CSS.Time.s(0)

    public static let oneSecond = W3C.CSS.Time.s(1)

    public static let halfSecond = W3C.CSS.Time.s(0.5)
}

extension W3C.CSS.Time: Binary.Serializable {
    /// A calculation is written by `W3C.CSS.Calculation.description`, which builds a new string.
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ time: borrowing Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        switch time {
        case .s(let value):
            W3C.CSS.Serialization.append(value, into: &buffer)
            W3C.CSS.Serialization.append("s", into: &buffer)

        case .ms(let value):
            W3C.CSS.Serialization.append(value, into: &buffer)
            W3C.CSS.Serialization.append("ms", into: &buffer)

        case .calculation(let calculation):
            W3C.CSS.Serialization.append(calculation.description, into: &buffer)
        }
    }
}

extension W3C.CSS.Time: CustomStringConvertible {
    public var description: String { String(self) }
}

extension W3C.CSS.Time {

    /// Two literal times of one unit combined by arithmetic; any other pair by one more node of a calculation.
    private static func combined(
        _ lhs: W3C.CSS.Time,
        _ rhs: W3C.CSS.Time,
        _ literal: (Double, Double) -> Double,
        node: (W3C.CSS.Calculation, W3C.CSS.Calculation) -> W3C.CSS.Calculation
    ) -> W3C.CSS.Time {
        switch (lhs, rhs) {
        case (.s(let left), .s(let right)): .s(literal(left, right))
        case (.ms(let left), .ms(let right)): .ms(literal(left, right))
        case (.s(let left), .ms(let right)): .s(literal(left, right / 1000))
        case (.ms(let left), .s(let right)): .ms(literal(left, right * 1000))
        default: .calculation(node(lhs.node, rhs.node))
        }
    }

    public static func + (lhs: W3C.CSS.Time, rhs: W3C.CSS.Time) -> W3C.CSS.Time {
        combined(lhs, rhs, +, node: W3C.CSS.Calculation.sum)
    }

    public static func - (lhs: W3C.CSS.Time, rhs: W3C.CSS.Time) -> W3C.CSS.Time {
        combined(lhs, rhs, -, node: W3C.CSS.Calculation.difference)
    }

    @_disfavoredOverload
    public static func * (lhs: W3C.CSS.Time, rhs: Double) -> W3C.CSS.Time {
        switch lhs {
        case .s(let value): .s(value * rhs)
        case .ms(let value): .ms(value * rhs)
        case .calculation(let calculation): .calculation(.product(calculation, .number(W3C.CSS.Number(rhs))))
        }
    }

    @_disfavoredOverload
    public static func / (lhs: W3C.CSS.Time, rhs: Double) -> W3C.CSS.Time {
        switch lhs {
        case .s(let value): .s(value / rhs)
        case .ms(let value): .ms(value / rhs)
        case .calculation(let calculation): .calculation(.quotient(calculation, .number(W3C.CSS.Number(rhs))))
        }
    }

    @_disfavoredOverload
    public static prefix func - (time: W3C.CSS.Time) -> W3C.CSS.Time {
        time * -1
    }
}

extension W3C.CSS.Time: ExpressibleByIntegerLiteral {

    public init(integerLiteral value: Int) {
        self = .s(Double(value))
    }
}

extension W3C.CSS.Time: ExpressibleByFloatLiteral {

    public init(floatLiteral value: Double) {
        self = .s(value)
    }
}

extension W3C.CSS.Time: Hashable {

    /// The literal time in seconds; nil where the time is a calculation.
    private var seconds: Double? {
        switch self {
        case .s(let value): value
        case .ms(let value): value / 1000
        case .calculation: nil
        }
    }

    /// Two literal times are equal where they last as long, whatever their units.
    public static func == (lhs: W3C.CSS.Time, rhs: W3C.CSS.Time) -> Bool {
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
