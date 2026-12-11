public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    @frozen public enum PaddingInlineEnd: Property, LengthPercentageConvertible {

        case lengthPercentage(LengthPercentage)

        case global(Global)
    }
}

extension W3C.CSS.PaddingInlineEnd {
    public static let property: String = "padding-inline-end"
}

extension W3C.CSS.PaddingInlineEnd: CustomStringConvertible {

    public var description: String {
        switch self {
        case .lengthPercentage(let lengthPercentage):
            return lengthPercentage.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.PaddingInlineEnd: ExpressibleByIntegerLiteral {

    public init(integerLiteral value: Int) {
        self = .lengthPercentage(.px(Double(value)))
    }
}

extension W3C.CSS.PaddingInlineEnd: ExpressibleByFloatLiteral {

    public init(floatLiteral lengthPercentage: Double) {
        self = .lengthPercentage(.px(lengthPercentage))
    }
}
