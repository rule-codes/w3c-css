public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum OverscrollBehaviorInline: Property {

        case auto

        case contain

        case none

        case global(Global)

    }
}

extension W3C.CSS.OverscrollBehaviorInline {
    public static let property: String = "overscroll-behavior-inline"

    public var description: String {
        switch self {
        case .auto: return "auto"
        case .contain: return "contain"
        case .none: return "none"
        case .global(let global): return global.description
        }
    }
}
