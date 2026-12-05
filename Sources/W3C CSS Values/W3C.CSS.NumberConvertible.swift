public import W3C_CSS_Shared

extension W3C.CSS {
    public protocol NumberConvertible: CalculationConvertible {

        static func number(_ number: Number) -> Self
    }
}

extension W3C.CSS.NumberConvertible {

    public init(_ number: W3C.CSS.Number) {
        self = .number(number)
    }

    public init(_ value: Double) {
        self = .number(W3C.CSS.Number(value))
    }

    public init(_ value: some BinaryInteger) {
        self = .number(W3C.CSS.Number(value))
    }
}

extension W3C.CSS.NumberConvertible {

    public static var zero: Self { .number(.zero) }

    public static var one: Self { .number(.one) }
}

extension W3C.CSS.NumberConvertible {
    public static func calc(_ calculation: W3C.CSS.Calculation) -> Self {
        .number(.calc(calculation))
    }
}
