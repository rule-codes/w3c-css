import Formatter
public import W3C_CSS_Shared

public enum Angle: Sendable, Hashable, ExpressibleByIntegerLiteral, ExpressibleByFloatLiteral {

    case deg(Double)

    case rad(Double)

    case grad(Double)

    case turn(Double)

    /// The math function that computes this angle.
    case calculation(W3C.CSS.Calculation)

    public init(integerLiteral value: Int) {
        self = .deg(Double(value))
    }

    public init(floatLiteral value: Double) {
        self = .deg(value)
    }
}

extension Angle {
    public static func degrees(_ value: Double) -> Self {
        .deg(value)
    }

    public static func gradians(_ value: Double) -> Self {
        .grad(value)
    }

    public static func radians(_ value: Double) -> Self {
        .rad(value)
    }
}

extension Angle: CustomStringConvertible {

    public var description: String {
        switch self {
        case .deg(let value):
            return "\(value.formatted(Formatter.Number()))deg"

        case .rad(let value):
            return "\(value.formatted(Formatter.Number()))rad"

        case .grad(let value):
            return "\(value.formatted(Formatter.Number()))grad"

        case .turn(let value):
            return "\(value.formatted(Formatter.Number()))turn"

        case .calculation(let calculation):
            return calculation.description
        }
    }
}

extension Angle: CalculationConvertible, SubstitutionConvertible {
    public static func substitution(_ substitution: W3C.CSS.Substitution) -> Angle {
        .calculation(.substitution(substitution))
    }
}

extension Angle {
    public static func calc(_ calculation: W3C.CSS.Calculation) -> Angle {
        .calculation(calculation)
    }
}
