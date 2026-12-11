public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum UserSelect: Property {

        case none

        case auto

        case text

        case all

        case global(Global)
    }
}

extension W3C.CSS.UserSelect {
    public static let property: String = "user-select"

    public var description: String {
        switch self {
        case .none: return "none"
        case .auto: return "auto"
        case .text: return "text"
        case .all: return "all"
        case .global(let global): return global.description
        }
    }
}
