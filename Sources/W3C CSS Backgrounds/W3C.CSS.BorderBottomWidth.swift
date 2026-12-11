public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BorderBottomWidth: Property {

        case width(BorderWidth)

        case global(Global)

        public init(_ width: BorderWidth) {
            self = .width(width)
        }
    }
}

extension W3C.CSS.BorderBottomWidth {
    public static let property: String = "border-bottom-width"
}

extension W3C.CSS.BorderBottomWidth: CustomStringConvertible {

    public var description: String {
        switch self {
        case .width(let width):
            return width.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.BorderBottomWidth {

    public static let `default` = W3C.CSS.BorderBottomWidth(.medium)

    public static let thin = W3C.CSS.BorderBottomWidth(.thin)

    public static let medium = W3C.CSS.BorderBottomWidth(.medium)

    public static let thick = W3C.CSS.BorderBottomWidth(.thick)
}
