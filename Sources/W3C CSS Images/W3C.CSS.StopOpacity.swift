public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum StopOpacity: Property {

        case number(Number)

        case percentage(Percentage)

        case global(Global)
    }
}

extension W3C.CSS.StopOpacity {
    public static let property: String = "stop-opacity"

    public var description: String {
        switch self {
        case .number(.literal(let value)):
            return Swift.min(1.0, Swift.max(0.0, value)).formatted(Formatter.Number())

        case .number(let number):
            return number.description

        case .percentage(let percentage):
            return percentage.description

        case .global(let global):
            return global.description
        }
    }

    public static func opacity(_ value: Double) -> Self {
        .number(.init(value))
    }

    public static func percent(_ value: Double) -> Self {
        .percentage(.init(value))
    }
}
