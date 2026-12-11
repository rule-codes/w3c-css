public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BorderTopStyle: Property {

        case lineStyle(LineStyle)

        case global(Global)

        public init(_ style: LineStyle) {
            self = .lineStyle(style)
        }
    }
}

extension W3C.CSS.BorderTopStyle: CustomStringConvertible {

    public var description: String {
        switch self {
        case .lineStyle(let lineStyle):
            return lineStyle.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.BorderTopStyle {
    public static let property: String = "border-top-style"

    public static let `default` = W3C.CSS.BorderTopStyle(.none)

    public static let none = W3C.CSS.BorderTopStyle(.none)

    public static let hidden = W3C.CSS.BorderTopStyle(.hidden)

    public static let solid = W3C.CSS.BorderTopStyle(.solid)

    public static let dotted = W3C.CSS.BorderTopStyle(.dotted)

    public static let dashed = W3C.CSS.BorderTopStyle(.dashed)

    public static let double = W3C.CSS.BorderTopStyle(.double)

    public static let groove = W3C.CSS.BorderTopStyle(.groove)

    public static let ridge = W3C.CSS.BorderTopStyle(.ridge)

    public static let inset = W3C.CSS.BorderTopStyle(.inset)

    public static let outset = W3C.CSS.BorderTopStyle(.outset)
}
