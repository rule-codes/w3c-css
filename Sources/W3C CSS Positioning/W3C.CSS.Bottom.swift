public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    @frozen public enum Bottom: Property, LengthPercentageConvertible {

        case auto

        case lengthPercentage(LengthPercentage)

        case global(Global)

    }
}

extension W3C.CSS.Bottom {
    public static let property: String = "bottom"
}

extension W3C.CSS.Bottom: CustomStringConvertible {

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
