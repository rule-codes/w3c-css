public import W3C_CSS_Shared

extension W3C.CSS {
    public enum NumberPercentage: Sendable, Hashable, NumberConvertible, W3C.CSS.PercentageConvertible, CalculationConvertible,
        SubstitutionConvertible
    {

        case number(Number)

        case percentage(Percentage)

        case calculation(W3C.CSS.Calculation)
    }
}

extension W3C.CSS.NumberPercentage: CustomStringConvertible {

    public var description: String {
        switch self {
        case .number(let number):
            return number.description

        case .percentage(let percentage):
            return percentage.description

        case .calculation(let calculation):
            return calculation.description
        }
    }
}

extension W3C.CSS.NumberPercentage: ExpressibleByIntegerLiteral {

    public init(integerLiteral value: IntegerLiteralType) {
        self = .number(.init(value))
    }
}

extension W3C.CSS.NumberPercentage: ExpressibleByFloatLiteral {

    public init(floatLiteral value: FloatLiteralType) {
        self = .number(.init(value))
    }
}

extension W3C.CSS.NumberPercentage {
    /// A custom property in place of the value is a leaf of a calculation, so it can be a term of one.
    public static func substitution(_ substitution: W3C.CSS.Substitution) -> W3C.CSS.NumberPercentage {
        .calculation(.substitution(substitution))
    }
}

extension W3C.CSS.NumberPercentage {
    public static func calc(_ calculation: W3C.CSS.Calculation) -> W3C.CSS.NumberPercentage {
        .calculation(calculation)
    }
}
