public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum TextDecorationStyle: Property {

        case solid

        case double

        case dotted

        case dashed

        case wavy

        case global(Global)
    }
}

extension W3C.CSS.TextDecorationStyle {
    public static let property: String = "text-decoration-style"
}

extension W3C.CSS.TextDecorationStyle: CustomStringConvertible {
    public var description: String {
        switch self {
        case .solid:
            return "solid"

        case .double:
            return "double"

        case .dotted:
            return "dotted"

        case .dashed:
            return "dashed"

        case .wavy:
            return "wavy"

        case .global(let global):
            return global.description
        }
    }
}
