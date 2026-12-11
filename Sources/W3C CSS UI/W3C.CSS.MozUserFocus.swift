public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum MozUserFocus: Property {

        case none

        case normal

        case ignore

        case global(Global)
    }
}

extension W3C.CSS.MozUserFocus {
    public static let property: String = "-moz-user-focus"

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .normal:
            return "normal"

        case .ignore:
            return "ignore"

        case .global(let global):
            return global.description
        }
    }
}
