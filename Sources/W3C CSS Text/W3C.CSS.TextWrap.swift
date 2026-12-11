public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum TextWrap: Property {

        case wrap

        case nowrap

        case balance

        case pretty

        case stable

        case global(Global)
    }
}

extension W3C.CSS.TextWrap {
    public static let property: String = "text-wrap"
}

extension W3C.CSS.TextWrap: CustomStringConvertible {

    public var description: String {
        switch self {
        case .wrap:
            return "wrap"

        case .nowrap:
            return "nowrap"

        case .balance:
            return "balance"

        case .pretty:
            return "pretty"

        case .stable:
            return "stable"

        case .global(let global):
            return global.description
        }
    }
}
