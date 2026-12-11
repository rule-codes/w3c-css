public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum FontSize: Property, LengthPercentageConvertible {

        case absoluteSize(W3C.CSS.AbsoluteSize)

        case relativeSize(W3C.CSS.RelativeSize)

        case lengthPercentage(LengthPercentage)

        case math

        case global(Global)
    }
}

extension W3C.CSS.FontSize {
    public static let property: String = "font-size"

    public static let xxSmall: W3C.CSS.FontSize = .absoluteSize(.xxSmall)
    public static let xSmall: W3C.CSS.FontSize = .absoluteSize(.xSmall)
    public static let small: W3C.CSS.FontSize = .absoluteSize(.small)
    public static let medium: W3C.CSS.FontSize = .absoluteSize(.medium)
    public static let large: W3C.CSS.FontSize = .absoluteSize(.large)
    public static let xLarge: W3C.CSS.FontSize = .absoluteSize(.xLarge)
    public static let xxLarge: W3C.CSS.FontSize = .absoluteSize(.xxLarge)
    public static let xxxLarge: W3C.CSS.FontSize = .absoluteSize(.xxxLarge)

    public static let smaller: W3C.CSS.FontSize = .relativeSize(.smaller)
    public static let larger: W3C.CSS.FontSize = .relativeSize(.larger)

    public var description: String {
        switch self {
        case .absoluteSize(let size):
            return size.description

        case .relativeSize(let size):
            return size.description

        case .lengthPercentage(let lengthPercentage):
            return lengthPercentage.description

        case .math:
            return "math"

        case .global(let value):
            return value.description
        }
    }
}
