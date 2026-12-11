public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BorderCollapse: Property {

        case collapse

        case separate

        case global(Global)
    }
}

extension W3C.CSS.BorderCollapse {
    public static let property: String = "border-collapse"
}

extension W3C.CSS.BorderCollapse: CustomStringConvertible {

    public var description: String {
        switch self {
        case .collapse:
            return "collapse"

        case .separate:
            return "separate"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.BorderCollapse {

    public static let `default` = W3C.CSS.BorderCollapse.separate
}
