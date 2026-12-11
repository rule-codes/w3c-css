public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum TextDecorationLine: Property {

        case value(TextDecorationLineValue)

        case values([TextDecorationLineValue])

        case global(Global)
    }
}

extension W3C.CSS.TextDecorationLine {
    public static let property: String = "text-decoration-line"
}

extension W3C.CSS.TextDecorationLineValue {
    public var description: String {
        switch self {
        case .none:
            return "none"

        case .underline:
            return "underline"

        case .overline:
            return "overline"

        case .lineThrough:
            return "line-through"

        case .blink:
            return "blink"

        case .spellingError:
            return "spelling-error"

        case .grammarError:
            return "grammar-error"
        }
    }
}

extension W3C.CSS.TextDecorationLine: CustomStringConvertible {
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
