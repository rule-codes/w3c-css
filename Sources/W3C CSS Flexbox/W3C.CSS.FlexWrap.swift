public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum FlexWrap: Property {

        case nowrap

        case wrap

        case wrapReverse

        case global(Global)
    }
}

extension W3C.CSS.FlexWrap {
    public static let property: String = "flex-wrap"

    public var description: String {
        switch self {
        case .nowrap:
            return "nowrap"

        case .wrap:
            return "wrap"

        case .wrapReverse:
            return "wrap-reverse"

        case .global(let value):
            return value.description
        }
    }
}
