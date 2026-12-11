public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum MarginBlockEnd: Property, LengthPercentageConvertible, ExpressibleByIntegerLiteral,
        ExpressibleByFloatLiteral
    {

        case lengthPercentage(LengthPercentage)

        case auto

        case global(Global)

        public init(floatLiteral value: Double) {
            self = .px(value)
        }

        public init(integerLiteral value: Int) {
            self = .px(Double(value))
        }
    }
}

extension W3C.CSS.MarginBlockEnd {
    public static let property: String = "margin-block-end"

    public var description: String {
        switch self {
        case .lengthPercentage(let value):
            return value.description

        case .auto:
            return "auto"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.MarginBlockEnd: W3C.CSS.LengthConvertible {}

extension W3C.CSS.MarginBlockEnd: W3C.CSS.AnchorSizeConvertible {}
