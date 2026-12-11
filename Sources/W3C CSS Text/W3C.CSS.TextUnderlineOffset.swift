public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    @frozen public enum TextUnderlineOffset: Property, LengthPercentageConvertible {

        case auto

        case lengthPercentage(LengthPercentage)

        case global(Global)
    }
}

extension W3C.CSS.TextUnderlineOffset {
    public static let property: String = "text-underline-offset"
}

extension W3C.CSS.TextUnderlineOffset: CustomStringConvertible {

    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .lengthPercentage(let value):
            return value.description

        case .global(let global):
            return global.description
        }
    }
}
