public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BorderRightStyle: Property {

        case lineStyle(LineStyle)

        case global(Global)

        public init(_ style: LineStyle) {
            self = .lineStyle(style)
        }
    }
}

extension W3C.CSS.BorderRightStyle: CustomStringConvertible {

    public var description: String {
        switch self {
        case .lineStyle(let lineStyle):
            return lineStyle.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.BorderRightStyle {
    public static let property: String = "border-right-style"

    public static let `default` = W3C.CSS.BorderRightStyle(.none)

    public static let none = W3C.CSS.BorderRightStyle(.none)

    public static let hidden = W3C.CSS.BorderRightStyle(.hidden)

    public static let solid = W3C.CSS.BorderRightStyle(.solid)

    public static let dotted = W3C.CSS.BorderRightStyle(.dotted)

    public static let dashed = W3C.CSS.BorderRightStyle(.dashed)

    public static let double = W3C.CSS.BorderRightStyle(.double)

    public static let groove = W3C.CSS.BorderRightStyle(.groove)

    public static let ridge = W3C.CSS.BorderRightStyle(.ridge)

    public static let inset = W3C.CSS.BorderRightStyle(.inset)

    public static let outset = W3C.CSS.BorderRightStyle(.outset)
}
