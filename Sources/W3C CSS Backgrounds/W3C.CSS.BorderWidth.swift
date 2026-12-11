public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BorderWidth: Property {

        case values(Values)

        case global(Global)

    }
}

extension W3C.CSS.BorderWidth {
    public static let property: String = "border-width"

    public init(_ width: Width) {
        self = .values(.init(width))
    }

    public init(vertical: Width, horizontal: Width) {
        self = .values(.init(vertical: vertical, horizontal: horizontal))
    }

    public init(top: Width, horizontal: Width, bottom: Width) {
        self = .values(.init(top: top, horizontal: horizontal, bottom: bottom))
    }

    public init(_ top: Width, _ right: Width, _ bottom: Width, _ left: Width) {
        self = .values(.init(top, right, bottom, left))
    }
}

extension W3C.CSS.BorderWidth: W3C.CSS.LengthConvertible {
    public static func length(_ length: W3C.CSS.Length) -> W3C.CSS.BorderWidth {
        .values(.init(.init(length)))
    }
}

extension W3C.CSS.BorderWidth: CustomStringConvertible {

    public var description: String {
        switch self {
        case .values(let values):
            return values.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.BorderWidth {

    public static let `default` = W3C.CSS.BorderWidth(.medium)

    public static let thin = W3C.CSS.BorderWidth(.thin)

    public static let medium = W3C.CSS.BorderWidth(.medium)

    public static let thick = W3C.CSS.BorderWidth(.thick)
}

extension W3C.CSS.BorderBottomWidth: W3C.CSS.LengthConvertible {
    public static func length(_ length: W3C.CSS.Length) -> W3C.CSS.BorderBottomWidth {
        .width(.values(.init(.length(length))))
    }
}
