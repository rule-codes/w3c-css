public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum Top: Sendable, Hashable, LengthPercentageConvertible, Property {
        case lengthPercentage(LengthPercentage)

        case auto

        case global(Global)
    }
}

extension W3C.CSS.Top {
    public static let property: String = "top"
}

extension W3C.CSS.Top: CustomStringConvertible {

    public var description: String {
        switch self {
        case .lengthPercentage(let lengthPercentage):
            return lengthPercentage.description

        case .auto:
            return "auto"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.Top {

    public static let zero: W3C.CSS.Top = .px(0)
}

extension W3C.CSS.Top: ExpressibleByIntegerLiteral, ExpressibleByFloatLiteral {

    public init(integerLiteral value: Int) {
        self = .px(Double(value))
    }

    public init(floatLiteral value: Double) {
        self = .px(value)
    }
}
