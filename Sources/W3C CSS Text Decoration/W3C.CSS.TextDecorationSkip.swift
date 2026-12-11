public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum TextDecorationSkip: Property {

        case value(TextDecorationSkipValue)

        case values([TextDecorationSkipValue])

        case global(Global)
    }
}

extension W3C.CSS.TextDecorationSkip {
    public static let property: String = "text-decoration-skip"
}

extension W3C.CSS.TextDecorationSkip: CustomStringConvertible {
    public var description: String {
        switch self {
        case .value(let value):
            return value.description

        case .values(let values):
            return W3C.CSS.Serialization.joined(values, separator: " ")

        case .global(let global):
            return global.description
        }
    }
}
