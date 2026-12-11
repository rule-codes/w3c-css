public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum OffsetDistance: Property, LengthPercentageConvertible {

        case lengthPercentage(LengthPercentage)

        case global(Global)
    }
}

extension W3C.CSS.OffsetDistance {
    public static let property: String = "offset-distance"
}

extension W3C.CSS.OffsetDistance: CustomStringConvertible {

    public var description: String {
        switch self {
        case .lengthPercentage(let lengthPercentage):
            return lengthPercentage.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.OffsetDistance {

    public static func percentage(_ value: Double) -> Self {
        .lengthPercentage(.percentage(W3C.CSS.Percentage(value)))
    }

    public static func px(_ value: Double) -> Self {
        .lengthPercentage(.px(value))
    }

    public static func em(_ value: Double) -> Self {
        .lengthPercentage(.em(value))
    }

    public static func rem(_ value: Double) -> Self {
        .lengthPercentage(.rem(value))
    }
}

extension W3C.CSS.OffsetDistance: ExpressibleByIntegerLiteral, ExpressibleByFloatLiteral {

    public init(integerLiteral value: Int) {
        self = .px(Double(value))
    }

    public init(floatLiteral value: Double) {
        self = .px(value)
    }
}
