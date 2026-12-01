public import W3C_CSS_Shared

public enum Frequency: Sendable, Hashable {

    case hz(Number)

    case khz(Number)

    /// The math function that computes this frequency.
    case calculation(W3C.CSS.Calculation)
}

extension Frequency: CalculationConvertible, SubstitutionConvertible {
    public static func substitution(_ substitution: W3C.CSS.Substitution) -> Frequency {
        .calculation(.substitution(substitution))
    }
}

extension Frequency: CustomStringConvertible {

    public var description: String {
        switch self {
        case .hz(let value):
            return "\(value)Hz"

        case .khz(let value):
            return "\(value)kHz"

        case .calculation(let calculation):
            return calculation.description
        }
    }
}

extension Frequency {
    public static func calc(_ calculation: W3C.CSS.Calculation) -> Frequency {
        .calculation(calculation)
    }
}
