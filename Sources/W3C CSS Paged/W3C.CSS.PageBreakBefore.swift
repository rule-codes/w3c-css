public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum PageBreakBefore: Property {

        case auto

        case always

        case avoid

        case left

        case right

        case global(Global)
    }
}

extension W3C.CSS.PageBreakBefore {
    public static let property: String = "page-break-before"
}

extension W3C.CSS.PageBreakBefore: CustomStringConvertible {

    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .always:
            return "always"

        case .avoid:
            return "avoid"

        case .left:
            return "left"

        case .right:
            return "right"

        case .global(let global):
            return global.description
        }
    }
}
