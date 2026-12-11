public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum ScrollBehavior: Property {

        case auto

        case smooth

        case global(Global)

    }
}

extension W3C.CSS.ScrollBehavior {
    public static let property: String = "scroll-behavior"

    public var description: String {
        switch self {
        case .auto: return "auto"
        case .smooth: return "smooth"
        case .global(let global): return global.description
        }
    }
}
