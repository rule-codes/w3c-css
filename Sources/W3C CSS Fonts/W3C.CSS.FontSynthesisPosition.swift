public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum FontSynthesisPosition: Property {

        case auto

        case none

        case global(Global)
    }
}

extension W3C.CSS.FontSynthesisPosition {
    public static let property: String = "font-synthesis-position"

    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .none:
            return "none"

        case .global(let value):
            return value.description
        }
    }
}
