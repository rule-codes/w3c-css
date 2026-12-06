public import W3C_CSS_Shared

extension W3C.CSS {
    /// A `<percentage>`: a literal, or the math function that computes it (CSS Values Level 4, section 5.5).
    public enum Percentage: Sendable, Hashable {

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

extension W3C.CSS.Percentage: W3C.CSS.CalculationConvertible, W3C.CSS.SubstitutionConvertible {
    public static func calc(_ calculation: W3C.CSS.Calculation) -> W3C.CSS.Percentage {
        .calculation(calculation)
    }

    public static func substitution(_ substitution: W3C.CSS.Substitution) -> W3C.CSS.Percentage {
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

extension W3C.CSS.Percentage {

    public static let zero = W3C.CSS.Percentage(0)

    public static let half = W3C.CSS.Percentage(50)

    public static let full = W3C.CSS.Percentage(100)
}

extension W3C.CSS.Percentage: Binary.Serializable {
    /// A calculation is written by `W3C.CSS.Calculation.description`, which builds a new string.
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ percentage: borrowing Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        switch percentage {
        case .literal(let value):
            W3C.CSS.Serialization.append(value, into: &buffer)
            W3C.CSS.Serialization.append("%", into: &buffer)

        case .calculation(let calculation):
            W3C.CSS.Serialization.append(calculation.description, into: &buffer)
        }
    }
}

extension W3C.CSS.Percentage: CustomStringConvertible {
    public var description: String { String(self) }
}

extension W3C.CSS.Percentage: ExpressibleByIntegerLiteral {

    public init(integerLiteral value: Int) {
        self.init(value)
    }
}

extension W3C.CSS.Percentage: ExpressibleByFloatLiteral {

    public init(floatLiteral value: Double) {
        self.init(value)
    }
}

extension W3C.CSS.Percentage {

    @_disfavoredOverload
    public static func + (lhs: W3C.CSS.Percentage, rhs: W3C.CSS.Percentage) -> W3C.CSS.Percentage {
        guard case .literal(let left) = lhs, case .literal(let right) = rhs else { return .calculation(.sum(lhs.node, rhs.node)) }
        return .literal(left + right)
    }

    @_disfavoredOverload
    public static func - (lhs: W3C.CSS.Percentage, rhs: W3C.CSS.Percentage) -> W3C.CSS.Percentage {
        guard case .literal(let left) = lhs, case .literal(let right) = rhs else { return .calculation(.difference(lhs.node, rhs.node)) }
        return .literal(left - right)
    }

    @_disfavoredOverload
    public static func * (lhs: W3C.CSS.Percentage, rhs: Double) -> W3C.CSS.Percentage {
        switch lhs {
        case .literal(let value): .literal(value * rhs)
        case .calculation(let calculation): .calculation(.product(calculation, .number(W3C.CSS.Number(rhs))))
        }
    }

    @_disfavoredOverload
    public static func / (lhs: W3C.CSS.Percentage, rhs: Double) -> W3C.CSS.Percentage {
        switch lhs {
        case .literal(let value): .literal(value / rhs)
        case .calculation(let calculation): .calculation(.quotient(calculation, .number(W3C.CSS.Number(rhs))))
        }
    }
}

extension Int {
    public var percentage: W3C.CSS.Percentage { .init(integerLiteral: self) }
    public var percent: W3C.CSS.Percentage { self.percentage }
}

extension Double {
    public var percentage: W3C.CSS.Percentage { .init(floatLiteral: self) }
    public var percent: W3C.CSS.Percentage { self.percentage }
}
