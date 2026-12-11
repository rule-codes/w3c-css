public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    @frozen public enum PaddingInlineStart: Property, LengthPercentageConvertible {

        case lengthPercentage(LengthPercentage)

        case global(Global)
    }
}

extension W3C.CSS.PaddingInlineStart {
    public static let property: String = "padding-inline-start"
}

extension W3C.CSS.PaddingInlineStart: CustomStringConvertible {

    public var description: String {
        switch self {
        case .lengthPercentage(let lengthPercentage):
            return lengthPercentage.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.PaddingInlineStart: ExpressibleByIntegerLiteral {

    public init(integerLiteral value: Int) {
        self = .lengthPercentage(.px(Double(value)))
    }
}

extension W3C.CSS.PaddingInlineStart: ExpressibleByFloatLiteral {

    public init(floatLiteral value: Double) {
        self = .lengthPercentage(.px(value))
    }
}
