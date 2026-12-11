public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum Hyphens: Property {

        case none

        case manual

        case auto

        case global(Global)
    }
}

extension W3C.CSS.Hyphens {
    public static let property: String = "hyphens"
    public var description: String {
        switch self {
        case .none:
            return "none"

        case .manual:
            return "manual"

        case .auto:
            return "auto"

        case .global(let global):
            return global.description
        }
    }
}
