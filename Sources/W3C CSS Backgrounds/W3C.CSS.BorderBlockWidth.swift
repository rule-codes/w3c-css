public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BorderBlockWidth: Property {

        case all(BorderWidth.Width)

        case startEnd(BorderWidth.Width, BorderWidth.Width)

        case global(Global)

        public init(_ width: BorderWidth.Width) {
            self = .all(width)
        }

        public init(start: BorderWidth.Width, end: BorderWidth.Width) {
            self = .startEnd(start, end)
        }
    }
}

extension W3C.CSS.BorderBlockWidth {
    public static let property: String = "border-block-width"
}

extension W3C.CSS.BorderBlockWidth {
    public var description: String {
        switch self {
        case .all(let width):
            return width.description

        case .startEnd(let start, let end):
            return "\(start.description) \(end.description)"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.BorderBlockWidth: W3C.CSS.LengthConvertible {
    public static func length(_ length: W3C.CSS.Length) -> Self {
        .all(.length(length))
    }
}

extension W3C.CSS.BorderBlockWidth {

    public static let `default` = W3C.CSS.BorderBlockWidth(.medium)

    public static let thin = W3C.CSS.BorderBlockWidth(.thin)

    public static let medium = W3C.CSS.BorderBlockWidth(.medium)

    public static let thick = W3C.CSS.BorderBlockWidth(.thick)

}
