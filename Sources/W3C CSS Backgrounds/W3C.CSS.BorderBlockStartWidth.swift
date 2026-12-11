public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BorderBlockStartWidth: Property {

        case width(BorderWidth)

        case global(Global)

        public init(_ width: BorderWidth) {
            self = .width(width)
        }
    }
}

extension W3C.CSS.BorderBlockStartWidth {
    public static let property: String = "border-block-start-width"
}

extension W3C.CSS.BorderBlockStartWidth: W3C.CSS.LengthConvertible {
    public static func length(_ length: W3C.CSS.Length) -> W3C.CSS.BorderBlockStartWidth {
        .width(.init(length))
    }
}

extension W3C.CSS.BorderBlockStartWidth: CustomStringConvertible {

    public var description: String {
        switch self {
        case .width(let width):
            return width.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.BorderBlockStartWidth {

    public static let `default` = W3C.CSS.BorderBlockStartWidth(.medium)

    public static let thin = W3C.CSS.BorderBlockStartWidth(.thin)

    public static let medium = W3C.CSS.BorderBlockStartWidth(.medium)

    public static let thick = W3C.CSS.BorderBlockStartWidth(.thick)

}
