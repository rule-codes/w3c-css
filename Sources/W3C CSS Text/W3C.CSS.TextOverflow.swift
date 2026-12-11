public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum TextOverflow: Property {

        case clip

        case ellipsis

        case string(W3C.CSSOM.String)

        case global(Global)
    }
}

extension W3C.CSS.TextOverflow {
    public static let property: String = "text-overflow"
}

extension W3C.CSS.TextOverflow: CustomStringConvertible {
    public var description: String {
        switch self {
        case .clip:
            return "clip"

        case .ellipsis:
            return "ellipsis"

        case .string(let value):
            return value.description

        case .global(let global):
            return global.description
        }
    }
}
