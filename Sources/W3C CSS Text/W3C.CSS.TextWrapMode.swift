public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum TextWrapMode: Property {

        case wrap

        case nowrap

        case global(Global)
    }
}

extension W3C.CSS.TextWrapMode {
    public static let property: String = "text-wrap-mode"
}

extension W3C.CSS.TextWrapMode: CustomStringConvertible {

    public var description: String {
        switch self {
        case .wrap:
            return "wrap"

        case .nowrap:
            return "nowrap"

        case .global(let global):
            return global.description
        }
    }
}
