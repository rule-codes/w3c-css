public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BorderBottomStyle: Property {

        case lineStyle(LineStyle)

        case global(Global)

        public init(_ style: LineStyle) {
            self = .lineStyle(style)
        }
    }
}

extension W3C.CSS.BorderBottomStyle {
    public static let property: String = "border-bottom-style"
}

extension W3C.CSS.BorderBottomStyle: CustomStringConvertible {

    public var description: String {
        switch self {
        case .lineStyle(let lineStyle):
            return lineStyle.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.BorderBottomStyle {

    public static let `default` = W3C.CSS.BorderBottomStyle(.none)

    public static let none = W3C.CSS.BorderBottomStyle(.none)

    public static let hidden = W3C.CSS.BorderBottomStyle(.hidden)

    public static let solid = W3C.CSS.BorderBottomStyle(.solid)

    public static let dotted = W3C.CSS.BorderBottomStyle(.dotted)

    public static let dashed = W3C.CSS.BorderBottomStyle(.dashed)

    public static let double = W3C.CSS.BorderBottomStyle(.double)

    public static let groove = W3C.CSS.BorderBottomStyle(.groove)

    public static let ridge = W3C.CSS.BorderBottomStyle(.ridge)

    public static let inset = W3C.CSS.BorderBottomStyle(.inset)

    public static let outset = W3C.CSS.BorderBottomStyle(.outset)
}
