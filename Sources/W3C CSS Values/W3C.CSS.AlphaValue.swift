public import W3C_CSS_Shared

extension W3C.CSS {
    public enum AlphaValue: Sendable, Hashable, ExpressibleByIntegerLiteral, ExpressibleByFloatLiteral,
        W3C.CSS.PercentageConvertible
    {

        case number(Number)

        case percentage(Percentage)

        public init(integerLiteral value: Int) {
            self = .number(.init(value))
        }

        public init(floatLiteral value: Double) {
            self = .number(.init(value))
        }
    }
}

extension W3C.CSS.AlphaValue: CustomStringConvertible {

    public var description: String {
        switch self {
        case .number(let number):
            return number.description

        case .percentage(let percentage):
            return percentage.description
        }
    }
}

extension W3C.CSS.AlphaValue: W3C.CSS.CalculationConvertible, W3C.CSS.SubstitutionConvertible {
    /// A calculation in place of an alpha value computes a number.
    public static func calc(_ calculation: W3C.CSS.Calculation) -> W3C.CSS.AlphaValue {
        .number(.calc(calculation))
    }

    public static func substitution(_ substitution: W3C.CSS.Substitution) -> W3C.CSS.AlphaValue {
        .number(.substitution(substitution))
    }
}
