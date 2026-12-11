public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS.Position {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum Property: W3C.CSS.Property {

        case `static`

        case relative

        case absolute

        case fixed

        case sticky

        case global(W3C.CSS.Global)
    }
}

extension W3C.CSS.Position.Property {
    public static let property: String = "position"

    public var description: String {
        switch self {
        case .static: return "static"
        case .relative: return "relative"
        case .absolute: return "absolute"
        case .fixed: return "fixed"
        case .sticky: return "sticky"
        case .global(let global): return global.description
        }
    }
}
