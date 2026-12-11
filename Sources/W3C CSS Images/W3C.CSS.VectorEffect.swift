public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum VectorEffect: Property {

        case none

        case nonScalingStroke

        case global(Global)
    }
}

extension W3C.CSS.VectorEffect {
    public static let property: String = "vector-effect"

    public var description: String {
        switch self {
        case .none: return "none"
        case .nonScalingStroke: return "non-scaling-stroke"
        case .global(let global): return global.description
        }
    }
}
