public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum FontVariantPosition: Property {

        case normal

        case sub

        case `super`

        case global(Global)
    }
}

extension W3C.CSS.FontVariantPosition {
    public static let property: String = "font-variant-position"

    public var description: String {
        switch self {
        case .normal:
            return "normal"

        case .sub:
            return "sub"

        case .super:
            return "super"

        case .global(let global):
            return global.description
        }
    }
}
