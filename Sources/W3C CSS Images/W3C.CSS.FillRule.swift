public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum FillRule: Property {

        case nonzero

        case evenodd

        case global(Global)
    }
}

extension W3C.CSS.FillRule {
    public static let property: String = "fill-rule"

    public var description: String {
        switch self {
        case .nonzero:
            return "nonzero"

        case .evenodd:
            return "evenodd"

        case .global(let value):
            return value.description
        }
    }
}
