public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum ClipRule: Property {

        case nonzero

        case evenodd

        case global(Global)
    }
}

extension W3C.CSS.ClipRule {
    public static let property: String = "clip-rule"

    public var description: String {
        switch self {
        case .nonzero: return "nonzero"
        case .evenodd: return "evenodd"
        case .global(let global): return global.description
        }
    }
}
