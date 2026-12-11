public import W3C_CSS

extension W3C.CSS.Compositing {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum Isolation: W3C.CSS.Property {

        case auto

        case isolate

        case global(W3C.CSS.Global)
    }
}

extension W3C.CSS.Compositing.Isolation {
    public static let property: String = "isolation"

    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .isolate:
            return "isolate"

        case .global(let global):
            return global.description
        }
    }
}
