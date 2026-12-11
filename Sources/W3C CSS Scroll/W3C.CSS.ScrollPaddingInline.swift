public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum ScrollPaddingInline: Property, LengthPercentageConvertible, CustomStringConvertible {

        case auto

        case lengthPercentage(LengthPercentage)

        case startEnd(start: LengthPercentage, end: LengthPercentage)

        case global(Global)

    }
}

extension W3C.CSS.ScrollPaddingInline {
    public static let property: String = "scroll-padding-inline"

    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .lengthPercentage(let value):
            return value.description

        case .startEnd(let start, let end):
            return "\(start.description) \(end.description)"

        case .global(let global):
            return global.description
        }
    }

    public static func all(_ value: W3C.CSS.LengthPercentage) -> W3C.CSS.ScrollPaddingInline {
        .lengthPercentage(value)
    }
}
