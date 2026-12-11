public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    @frozen public enum OverscrollBehaviorY: Property {

        case auto

        case contain

        case none

        case global(Global)

    }
}

extension W3C.CSS.OverscrollBehaviorY {
    public static let property: String = "overscroll-behavior-y"

    public var description: String {
        switch self {
        case .auto: return "auto"
        case .contain: return "contain"
        case .none: return "none"
        case .global(let global): return global.description
        }
    }
}
