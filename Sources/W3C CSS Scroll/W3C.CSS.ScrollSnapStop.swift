public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum ScrollSnapStop: Property {

        case normal

        case always

        case global(Global)

    }
}

extension W3C.CSS.ScrollSnapStop {
    public static let property: String = "scroll-snap-stop"

    public var description: String {
        switch self {
        case .normal: return "normal"
        case .always: return "always"
        case .global(let global): return global.description
        }
    }
}
