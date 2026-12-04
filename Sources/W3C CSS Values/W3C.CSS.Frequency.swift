public import W3C_CSS_Shared

extension W3C.CSS {
    public enum Frequency: Sendable, Hashable {

        case hz(Number)

        case khz(Number)

        /// The math function that computes this frequency.
        case calculation(W3C.CSS.Calculation)
    }
}

extension W3C.CSS.Frequency: W3C.CSS.CalculationConvertible, W3C.CSS.SubstitutionConvertible {
    public static func substitution(_ substitution: W3C.CSS.Substitution) -> W3C.CSS.Frequency {
        .calculation(.substitution(substitution))
    }
}

extension W3C.CSS.Frequency: CustomStringConvertible {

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

extension W3C.CSS.Frequency {
    public static func calc(_ calculation: W3C.CSS.Calculation) -> W3C.CSS.Frequency {
        .calculation(calculation)
    }
}
