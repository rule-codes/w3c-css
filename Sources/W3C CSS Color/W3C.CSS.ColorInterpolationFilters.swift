public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum ColorInterpolationFilters: Property {

        case linearRGB

        case sRGB

        case auto

        case global(Global)
    }
}

extension W3C.CSS.ColorInterpolationFilters {
    public static let property: String = "color-interpolation-filters"

    public var description: String {
        switch self {
        case .linearRGB: return "linearRGB"
        case .sRGB: return "sRGB"
        case .auto: return "auto"
        case .global(let global): return global.description
        }
    }
}
