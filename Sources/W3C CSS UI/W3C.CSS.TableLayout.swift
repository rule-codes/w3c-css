public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum TableLayout: Property {

        case auto

        case fixed

        case global(Global)
    }
}

extension W3C.CSS.TableLayout {
    public static let property: String = "table-layout"

    public var description: String {
        switch self {
        case .auto: return "auto"
        case .fixed: return "fixed"
        case .global(let global): return global.description
        }
    }
}
