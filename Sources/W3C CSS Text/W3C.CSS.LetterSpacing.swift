public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum LetterSpacing: Property, LengthPercentageConvertible {

        case normal

        case lengthPercentage(LengthPercentage)

        case global(Global)
    }
}

extension W3C.CSS.LetterSpacing {
    public static let property: String = "letter-spacing"

    public var description: String {
        switch self {
        case .normal:
            return "normal"

        case .lengthPercentage(let lengthPercentage):
            return lengthPercentage.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.LetterSpacing: ExpressibleByIntegerLiteral, ExpressibleByFloatLiteral {

    public init(integerLiteral value: Int) {
        self = .px(Double(value))
    }

    public init(floatLiteral value: Double) {
        self = .px(value)
    }
}

extension W3C.CSS.LetterSpacing {

    public static let zero: W3C.CSS.LetterSpacing = .px(0)

    public static let tight: W3C.CSS.LetterSpacing = .em(-0.05)

    public static let wide: W3C.CSS.LetterSpacing = .em(0.1)

    public static let veryWide: W3C.CSS.LetterSpacing = .em(0.25)
}
