public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum WebkitTouchCallout: Property {

        case `default`

        case none

        case global(Global)
    }
}

extension W3C.CSS.WebkitTouchCallout {
    public static let property: String = "-webkit-touch-callout"

    public var description: String {
        switch self {
        case .default:
            return "default"

        case .none:
            return "none"

        case .global(let global):
            return global.description
        }
    }
}
