public import W3C_CSS_Shared

extension W3C.CSS {
    public protocol AngleConvertible: CalculationConvertible {

        static func angle(_ angle: Angle) -> Self
    }
}

extension W3C.CSS.AngleConvertible {

    public init(_ angle: W3C.CSS.Angle) {
        self = .angle(angle)
    }
}

extension W3C.CSS.AngleConvertible {

    public static func deg(_ value: Double) -> Self {
        .angle(.deg(value))
    }

    public static func rad(_ value: Double) -> Self {
        .angle(.rad(value))
    }

    public static func grad(_ value: Double) -> Self {
        .angle(.grad(value))
    }

    public static func turn(_ value: Double) -> Self {
        .angle(.turn(value))
    }

    public static func degrees(_ value: Double) -> Self {
        return .angle(.degrees(value))
    }

    public static func gradians(_ value: Double) -> Self {
        return .angle(.gradians(value))
    }

    public static func radians(_ value: Double) -> Self {
        return .angle(.radians(value))
    }
}

extension W3C.CSS.AngleConvertible {
    public static func calc(_ calculation: W3C.CSS.Calculation) -> Self {
        .angle(.calculation(calculation))
    }
}
