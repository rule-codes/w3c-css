public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BorderBlockStyle: Property {

        case all(LineStyle)

        case startEnd(LineStyle, LineStyle)

        case global(Global)

        public init(_ style: LineStyle) {
            self = .all(style)
        }

        public init(start: LineStyle, end: LineStyle) {
            self = .startEnd(start, end)
        }
    }
}

extension W3C.CSS.BorderBlockStyle {
    public static let property: String = "border-block-style"
}

extension W3C.CSS.BorderBlockStyle {
    public var description: String {
        switch self {
        case .all(let style):
            return style.description

        case .startEnd(let start, let end):
            return "\(start.description) \(end.description)"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.BorderBlockStyle {

    public static let `default` = W3C.CSS.BorderBlockStyle(.none)

    public static let none = W3C.CSS.BorderBlockStyle(.none)

    public static let hidden = W3C.CSS.BorderBlockStyle(.hidden)

    public static let solid = W3C.CSS.BorderBlockStyle(.solid)

    public static let dotted = W3C.CSS.BorderBlockStyle(.dotted)

    public static let dashed = W3C.CSS.BorderBlockStyle(.dashed)

    public static let double = W3C.CSS.BorderBlockStyle(.double)

    public static let groove = W3C.CSS.BorderBlockStyle(.groove)

    public static let ridge = W3C.CSS.BorderBlockStyle(.ridge)

    public static let inset = W3C.CSS.BorderBlockStyle(.inset)

    public static let outset = W3C.CSS.BorderBlockStyle(.outset)
}
