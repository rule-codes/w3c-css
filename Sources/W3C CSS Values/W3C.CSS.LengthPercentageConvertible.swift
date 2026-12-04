public import W3C_CSS_Shared

extension W3C.CSS {
    public protocol LengthPercentageConvertible: LengthConvertible & W3C.CSS.PercentageConvertible {
        static func lengthPercentage(_ value: LengthPercentage) -> Self
    }
}

extension W3C.CSS.LengthPercentageConvertible {
    public static func length(_ length: W3C.CSS.Length) -> Self {
        .lengthPercentage(.length(length))
    }

    public static func percentage(_ percentage: W3C.CSS.Percentage) -> Self {
        .lengthPercentage(.percentage(percentage))
    }
}

extension W3C.CSS.LengthPercentageConvertible {
    public static var zero: Self { .length(.zero) }

    public static func calc(_ calculation: W3C.CSS.Calculation) -> Self {
        .lengthPercentage(.calculation(calculation))
    }
}

extension W3C.CSS.LengthPercentageConvertible {
    public init(
        _ value: W3C.CSS.LengthPercentage
    ) {
        self = .lengthPercentage(value)
    }
}
