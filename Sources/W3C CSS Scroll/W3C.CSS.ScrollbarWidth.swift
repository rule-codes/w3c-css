public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum ScrollbarWidth: Property {

        case auto

        case thin

        case none

        case global(Global)
    }
}

extension W3C.CSS.ScrollbarWidth {
    public static let property: String = "scrollbar-width"
}

extension W3C.CSS.ScrollbarWidth: CustomStringConvertible {
    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .thin:
            return "thin"

        case .none:
            return "none"

        case .global(let global):
            return global.description
        }
    }
}
