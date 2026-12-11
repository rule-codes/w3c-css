public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BorderBlockStartStyle: Property {

        case lineStyle(LineStyle)

        case global(Global)

        public init(_ style: LineStyle) {
            self = .lineStyle(style)
        }
    }
}

extension W3C.CSS.BorderBlockStartStyle {
    public static let property: String = "border-block-start-style"
}

extension W3C.CSS.BorderBlockStartStyle: CustomStringConvertible {

    public var description: String {
        switch self {
        case .lineStyle(let lineStyle):
            return lineStyle.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.BorderBlockStartStyle {

    public static let `default` = W3C.CSS.BorderBlockStartStyle(.none)

    public static let none = W3C.CSS.BorderBlockStartStyle(.none)

    public static let hidden = W3C.CSS.BorderBlockStartStyle(.hidden)

    public static let solid = W3C.CSS.BorderBlockStartStyle(.solid)

    public static let dotted = W3C.CSS.BorderBlockStartStyle(.dotted)

    public static let dashed = W3C.CSS.BorderBlockStartStyle(.dashed)

    public static let double = W3C.CSS.BorderBlockStartStyle(.double)

    public static let groove = W3C.CSS.BorderBlockStartStyle(.groove)

    public static let ridge = W3C.CSS.BorderBlockStartStyle(.ridge)

    public static let inset = W3C.CSS.BorderBlockStartStyle(.inset)

    public static let outset = W3C.CSS.BorderBlockStartStyle(.outset)
}
