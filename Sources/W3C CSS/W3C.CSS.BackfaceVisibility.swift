extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BackfaceVisibility: Property {

        case visible

        case hidden

        case global(Global)
    }
}

extension W3C.CSS.BackfaceVisibility {
    public static let property: String = "backface-visibility"
}

extension W3C.CSS.BackfaceVisibility: CustomStringConvertible {

    public var description: String {
        switch self {
        case .visible:
            return "visible"

        case .hidden:
            return "hidden"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.BackfaceVisibility {

    public static let `default` = W3C.CSS.BackfaceVisibility.visible
}
