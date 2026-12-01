public import W3C_CSS_Shared

public enum AlphaValue: Sendable, Hashable, ExpressibleByIntegerLiteral, ExpressibleByFloatLiteral,
    PercentageConvertible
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

extension AlphaValue: CustomStringConvertible {

    public var description: String {
        switch self {
        case .number(let number):
            return number.description

        case .percentage(let percentage):
            return percentage.description
        }
    }
}

extension AlphaValue: CalculationConvertible, SubstitutionConvertible {
    /// A calculation in place of an alpha value computes a number.
    public static func calc(_ calculation: W3C.CSS.Calculation) -> AlphaValue {
        .number(.calc(calculation))
    }

    public static func substitution(_ substitution: W3C.CSS.Substitution) -> AlphaValue {
        .number(.substitution(substitution))
    }
}
