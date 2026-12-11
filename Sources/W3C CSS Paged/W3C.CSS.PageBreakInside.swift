public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum PageBreakInside: Property {

        case auto

        case avoid

        case global(Global)
    }
}

extension W3C.CSS.PageBreakInside {
    public static let property: String = "page-break-inside"
}

extension W3C.CSS.PageBreakInside: CustomStringConvertible {

    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .avoid:
            return "avoid"

        case .global(let global):
            return global.description
        }
    }
}
