public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum HyphenateCharacter: Property {

        case auto

        case string(W3C.CSSOM.String)

        case global(Global)
    }
}

extension W3C.CSS.HyphenateCharacter {
    public static let property: String = "hyphenate-character"
    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .string(let string):
            return string.description

        case .global(let global):
            return global.description
        }
    }
}
