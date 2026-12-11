public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BorderInlineEndStyle: Property {

        case lineStyle(LineStyle)

        case global(Global)

        public init(_ style: LineStyle) {
            self = .lineStyle(style)
        }
    }
}

extension W3C.CSS.BorderInlineEndStyle {
    public static let property: String = "border-inline-end-style"
}

extension W3C.CSS.BorderInlineEndStyle: CustomStringConvertible {

    public var description: String {
        switch self {
        case .lineStyle(let lineStyle):
            return lineStyle.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.BorderInlineEndStyle {

    public static let `default` = W3C.CSS.BorderInlineEndStyle(.none)

    public static let none = W3C.CSS.BorderInlineEndStyle(.none)

    public static let hidden = W3C.CSS.BorderInlineEndStyle(.hidden)

    public static let dotted = W3C.CSS.BorderInlineEndStyle(.dotted)

    public static let dashed = W3C.CSS.BorderInlineEndStyle(.dashed)

    public static let solid = W3C.CSS.BorderInlineEndStyle(.solid)

    public static let double = W3C.CSS.BorderInlineEndStyle(.double)

    public static let groove = W3C.CSS.BorderInlineEndStyle(.groove)

    public static let ridge = W3C.CSS.BorderInlineEndStyle(.ridge)

    public static let inset = W3C.CSS.BorderInlineEndStyle(.inset)

    public static let outset = W3C.CSS.BorderInlineEndStyle(.outset)
}
