public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum TextDecorationSkipInk: Property {

        case auto

        case none

        case all

        case global(Global)
    }
}

extension W3C.CSS.TextDecorationSkipInk {
    public static let property: String = "text-decoration-skip-ink"
}

extension W3C.CSS.TextDecorationSkipInk: CustomStringConvertible {
    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .none:
            return "none"

        case .all:
            return "all"

        case .global(let global):
            return global.description
        }
    }
}
