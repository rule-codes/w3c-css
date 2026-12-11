public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    @frozen public enum PaddingBlockEnd: Property, LengthPercentageConvertible {

        case lengthPercentage(LengthPercentage)

        case global(Global)
    }
}

extension W3C.CSS.PaddingBlockEnd {
    public static let property: String = "padding-block-end"
}

extension W3C.CSS.PaddingBlockEnd: CustomStringConvertible {

    public var description: String {
        switch self {
        case .lengthPercentage(let lengthPercentage):
            return lengthPercentage.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.PaddingBlockEnd: ExpressibleByIntegerLiteral {

    public init(integerLiteral value: Int) {
        self = .lengthPercentage(.px(Double(value)))
    }
}

extension W3C.CSS.PaddingBlockEnd: ExpressibleByFloatLiteral {

    public init(floatLiteral value: Double) {
        self = .lengthPercentage(.px(value))
    }
}
