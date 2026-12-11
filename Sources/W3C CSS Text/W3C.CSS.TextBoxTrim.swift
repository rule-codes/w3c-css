public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum TextBoxTrim: Property {

        case none

        case trimBoth

        case trimStart

        case trimEnd

        case global(Global)
    }
}

extension W3C.CSS.TextBoxTrim {
    public static let property: String = "text-box-trim"
    public var description: String {
        switch self {
        case .none:
            return "none"

        case .trimBoth:
            return "trim-both"

        case .trimStart:
            return "trim-start"

        case .trimEnd:
            return "trim-end"

        case .global(let global):
            return global.description
        }
    }
}
