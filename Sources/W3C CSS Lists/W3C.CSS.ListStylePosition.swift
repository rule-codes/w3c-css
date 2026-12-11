public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum ListStylePosition: Property {

        case inside

        case outside

        case global(Global)
    }
}

extension W3C.CSS.ListStylePosition {
    public static let property: String = "list-style-position"

    public var description: String {
        switch self {
        case .inside:
            return "inside"

        case .outside:
            return "outside"

        case .global(let global):
            return global.description
        }
    }
}
