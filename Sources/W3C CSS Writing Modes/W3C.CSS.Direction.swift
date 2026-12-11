public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum Direction: Property {

        case ltr

        case rtl

        case global(Global)
    }
}

extension W3C.CSS.Direction {
    public static let property: String = "direction"

    public var description: String {
        switch self {
        case .ltr: return "ltr"
        case .rtl: return "rtl"
        case .global(let global): return global.description
        }
    }
}
