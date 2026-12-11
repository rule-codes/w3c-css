public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BorderInlineStartStyle: Property {

        case lineStyle(LineStyle)

        case global(Global)

        public init(_ style: LineStyle) {
            self = .lineStyle(style)
        }
    }
}

extension W3C.CSS.BorderInlineStartStyle {
    public static let property: String = "border-inline-start-style"
}

extension W3C.CSS.BorderInlineStartStyle: CustomStringConvertible {

    public var description: String {
        switch self {
        case .lineStyle(let lineStyle):
            return lineStyle.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.BorderInlineStartStyle {

    public static let `default` = W3C.CSS.BorderInlineStartStyle(.none)

    public static let none = W3C.CSS.BorderInlineStartStyle(.none)

    public static let hidden = W3C.CSS.BorderInlineStartStyle(.hidden)

    public static let dotted = W3C.CSS.BorderInlineStartStyle(.dotted)

    public static let dashed = W3C.CSS.BorderInlineStartStyle(.dashed)

    public static let solid = W3C.CSS.BorderInlineStartStyle(.solid)

    public static let double = W3C.CSS.BorderInlineStartStyle(.double)

    public static let groove = W3C.CSS.BorderInlineStartStyle(.groove)

    public static let ridge = W3C.CSS.BorderInlineStartStyle(.ridge)

    public static let inset = W3C.CSS.BorderInlineStartStyle(.inset)

    public static let outset = W3C.CSS.BorderInlineStartStyle(.outset)
}
