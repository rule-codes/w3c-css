extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BoxDecorationBreak: Property {

        case slice

        case clone

        case global(Global)

    }
}

extension W3C.CSS.BoxDecorationBreak {
    public static let property: String = "box-decoration-break"

    public var description: String {
        switch self {
        case .slice:
            return "slice"

        case .clone:
            return "clone"

        case .global(let global):
            return global.description
        }
    }
}
