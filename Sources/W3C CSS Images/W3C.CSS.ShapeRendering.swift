public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum ShapeRendering: Property {

        case auto

        case crispEdges

        case geometricPrecision

        case optimizeSpeed

        case global(Global)
    }
}

extension W3C.CSS.ShapeRendering {
    public static let property: String = "shape-rendering"

    public var description: String {
        switch self {
        case .auto: return "auto"
        case .crispEdges: return "crispEdges"
        case .geometricPrecision: return "geometricPrecision"
        case .optimizeSpeed: return "optimizeSpeed"
        case .global(let global): return global.description
        }
    }
}
