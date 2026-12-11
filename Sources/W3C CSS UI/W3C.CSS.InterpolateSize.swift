public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum InterpolateSize: Property {

        case numericOnly

        case allowKeywords

        case global(Global)
    }
}

extension W3C.CSS.InterpolateSize {
    public static let property: String = "interpolate-size"

    public var description: String {
        switch self {
        case .numericOnly:
            return "numeric-only"

        case .allowKeywords:
            return "allow-keywords"

        case .global(let global):
            return global.description
        }
    }
}
