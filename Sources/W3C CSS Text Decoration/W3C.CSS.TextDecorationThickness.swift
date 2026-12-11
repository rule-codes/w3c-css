public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum TextDecorationThickness: Property, LengthPercentageConvertible {

        case auto

        case fromFont

        case lengthPercentage(LengthPercentage)

        case global(Global)
    }
}

extension W3C.CSS.TextDecorationThickness {
    public static let property: String = "text-decoration-thickness"
}

extension W3C.CSS.TextDecorationThickness: CustomStringConvertible {
    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .fromFont:
            return "from-font"

        case .lengthPercentage(let lengthPercentage):
            return lengthPercentage.description

        case .global(let global):
            return global.description
        }
    }
}
