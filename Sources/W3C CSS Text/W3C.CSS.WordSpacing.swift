public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum WordSpacing: Property {

        case normal

        case length(Length)

        case global(Global)
    }
}

extension W3C.CSS.WordSpacing {
    public static let property: String = "word-spacing"
    public var description: String {
        switch self {
        case .normal:
            return "normal"

        case .length(let length):
            return length.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.WordSpacing: W3C.CSS.LengthConvertible {}
