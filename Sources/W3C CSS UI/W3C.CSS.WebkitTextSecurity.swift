public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum WebkitTextSecurity: Property {

        case none

        case disc

        case circle

        case square

        case global(Global)
    }
}

extension W3C.CSS.WebkitTextSecurity {
    public static let property: String = "-webkit-text-security"

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .disc:
            return "disc"

        case .circle:
            return "circle"

        case .square:
            return "square"

        case .global(let global):
            return global.description
        }
    }
}
