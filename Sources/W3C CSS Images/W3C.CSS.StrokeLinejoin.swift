public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum StrokeLinejoin: Property {

        case miter

        case bevel

        case round

        case global(Global)
    }
}

extension W3C.CSS.StrokeLinejoin {
    public static let property: String = "stroke-linejoin"

    public var description: String {
        switch self {
        case .miter: return "miter"
        case .bevel: return "bevel"
        case .round: return "round"
        case .global(let global): return global.description
        }
    }
}
