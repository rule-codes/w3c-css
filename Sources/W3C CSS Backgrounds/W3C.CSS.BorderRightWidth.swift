public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BorderRightWidth: Property {

        case width(BorderWidth)

        case global(Global)

        public init(_ width: BorderWidth) {
            self = .width(width)
        }
    }
}

extension W3C.CSS.BorderRightWidth: CustomStringConvertible {

    public var description: String {
        switch self {
        case .width(let width):
            return width.description

        case .global(let global):
            return global.description
        }
    }
}
extension W3C.CSS.BorderRightWidth: W3C.CSS.LengthConvertible {
    public static func length(_ length: W3C.CSS.Length) -> W3C.CSS.BorderRightWidth {
        .width(.length(length))
    }
}

extension W3C.CSS.BorderRightWidth {
    public static let property: String = "border-right-width"

    public static let `default` = W3C.CSS.BorderRightWidth(.medium)

    public static let thin = W3C.CSS.BorderRightWidth(.thin)

    public static let medium = W3C.CSS.BorderRightWidth(.medium)

    public static let thick = W3C.CSS.BorderRightWidth(.thick)

}
