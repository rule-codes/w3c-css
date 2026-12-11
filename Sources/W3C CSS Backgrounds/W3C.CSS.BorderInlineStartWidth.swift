public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BorderInlineStartWidth: Property {

        case width(BorderWidth.Width)

        case global(Global)

        public init(_ width: BorderWidth.Width) {
            self = .width(width)
        }
    }
}

extension W3C.CSS.BorderInlineStartWidth {
    public static let property: String = "border-inline-start-width"
}

extension W3C.CSS.BorderInlineStartWidth: CustomStringConvertible {

    public var description: String {
        switch self {
        case .width(let width):
            return width.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.BorderInlineStartWidth: W3C.CSS.LengthConvertible {
    public static func length(_ length: W3C.CSS.Length) -> W3C.CSS.BorderInlineStartWidth {
        W3C.CSS.BorderInlineStartWidth.width(.length(length))
    }

}

extension W3C.CSS.BorderInlineStartWidth {

    public static let `default` = W3C.CSS.BorderInlineStartWidth(.medium)

    public static let thin = W3C.CSS.BorderInlineStartWidth(.thin)

    public static let medium = W3C.CSS.BorderInlineStartWidth(.medium)

    public static let thick = W3C.CSS.BorderInlineStartWidth(.thick)
}
