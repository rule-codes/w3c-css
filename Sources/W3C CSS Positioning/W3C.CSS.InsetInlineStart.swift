public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum InsetInlineStart: Property, LengthPercentageConvertible {

        case auto

        case lengthPercentage(LengthPercentage)

        case global(Global)
    }
}

extension W3C.CSS.InsetInlineStart {
    public static let property: String = "inset-inline-start"

    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .lengthPercentage(let value):
            return value.description

        case .global(let value):
            return value.description
        }
    }
}

extension W3C.CSS.InsetInlineStart {

    public init(_ value: Double) {
        self = .lengthPercentage(.px(value))
    }

    public init(_ value: some BinaryInteger) {
        self = .lengthPercentage(.px(Double(value)))
    }
}

extension W3C.CSS.InsetInlineStart: W3C.CSS.LengthConvertible {}
