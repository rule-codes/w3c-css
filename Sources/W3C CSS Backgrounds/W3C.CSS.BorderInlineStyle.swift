public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BorderInlineStyle: Property {

        case lineStyle(LineStyle)

        case global(Global)

        public init(_ style: LineStyle) {
            self = .lineStyle(style)
        }
    }
}

extension W3C.CSS.BorderInlineStyle: CustomStringConvertible {

    public var description: String {
        switch self {
        case .lineStyle(let lineStyle):
            return lineStyle.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.BorderInlineStyle {
    public static let property: String = "border-inline-style"

    public static let `default` = W3C.CSS.BorderInlineStyle(.none)

    public static let none = W3C.CSS.BorderInlineStyle(.none)

    public static let hidden = W3C.CSS.BorderInlineStyle(.hidden)

    public static let solid = W3C.CSS.BorderInlineStyle(.solid)

    public static let dashed = W3C.CSS.BorderInlineStyle(.dashed)

    public static let dotted = W3C.CSS.BorderInlineStyle(.dotted)

    public static let double = W3C.CSS.BorderInlineStyle(.double)

    public static let groove = W3C.CSS.BorderInlineStyle(.groove)

    public static let ridge = W3C.CSS.BorderInlineStyle(.ridge)

    public static let inset = W3C.CSS.BorderInlineStyle(.inset)

    public static let outset = W3C.CSS.BorderInlineStyle(.outset)
}
