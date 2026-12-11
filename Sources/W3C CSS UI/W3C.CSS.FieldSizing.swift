public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum FieldSizing: Property {

        case content

        case fixed

        case global(Global)
    }
}

extension W3C.CSS.FieldSizing {
    public static let property: String = "field-sizing"

    public var description: String {
        switch self {
        case .content:
            return "content"

        case .fixed:
            return "fixed"

        case .global(let value):
            return value.description
        }
    }
}
