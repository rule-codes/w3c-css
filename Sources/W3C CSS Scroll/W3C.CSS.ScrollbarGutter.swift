public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum ScrollbarGutter: Property {

        case auto

        case stable

        case stableBothEdges

        case global(Global)

    }
}

extension W3C.CSS.ScrollbarGutter {
    public static let property: String = "scrollbar-gutter"

    public var description: String {
        switch self {
        case .auto: return "auto"
        case .stable: return "stable"
        case .stableBothEdges: return "stable both-edges"
        case .global(let global): return global.description
        }
    }
}
