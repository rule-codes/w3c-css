public import W3C_CSS_Shared

extension W3C.CSS {
    public enum LengthPercentage: Sendable, Hashable, LengthConvertible, W3C.CSS.PercentageConvertible, CalculationConvertible,
        SubstitutionConvertible
    {

        case length(Length)

        case percentage(Percentage)

        case calculation(W3C.CSS.Calculation)
    }
}

extension W3C.CSS.LengthPercentage {

    public static func px(_ value: Double) -> W3C.CSS.LengthPercentage {
        return .length(.px(value))
    }

    public static func em(_ value: Double) -> W3C.CSS.LengthPercentage {
        return .length(.em(value))
    }

    public static func rem(_ value: Double) -> W3C.CSS.LengthPercentage {
        return .length(.rem(value))
    }

    public static let auto: W3C.CSS.LengthPercentage = .length(.auto)

    public static func px(_ value: some BinaryInteger) -> W3C.CSS.LengthPercentage {
        return .length(.px(Double(value)))
    }

    public static func em(_ value: some BinaryInteger) -> W3C.CSS.LengthPercentage {
        return .length(.em(Double(value)))
    }

    public static func rem(_ value: some BinaryInteger) -> W3C.CSS.LengthPercentage {
        return .length(.rem(Double(value)))
    }

    public static func percentage(_ value: some BinaryInteger) -> W3C.CSS.LengthPercentage {
        return .percentage(W3C.CSS.Percentage(value))
    }
}

extension W3C.CSS.LengthPercentage: CustomStringConvertible {

    public var description: String {
        switch self {
        case .length(let length):
            return length.description

        case .percentage(let percentage):
            return percentage.description

        case .calculation(let calculation):
            return calculation.description
        }
    }
}

extension W3C.CSS.LengthPercentage: ExpressibleByIntegerLiteral {

    public init(integerLiteral value: IntegerLiteralType) {
        self = .length(.px(Double(value)))
    }
}

extension W3C.CSS.LengthPercentage: ExpressibleByFloatLiteral {

    public init(floatLiteral value: FloatLiteralType) {
        self = .length(.px(value))
    }
}

extension W3C.CSS.LengthPercentage {
    public static let zero: Self = .length(.zero)
}

extension W3C.CSS.LengthPercentage {
    /// A custom property in place of the value is a leaf of a calculation, so it can be a term of one.
    public static func substitution(_ substitution: W3C.CSS.Substitution) -> W3C.CSS.LengthPercentage {
        .calculation(.substitution(substitution))
    }
}

extension W3C.CSS.LengthPercentage {
    public static func calc(_ calculation: W3C.CSS.Calculation) -> W3C.CSS.LengthPercentage {
        .calculation(calculation)
    }
}
