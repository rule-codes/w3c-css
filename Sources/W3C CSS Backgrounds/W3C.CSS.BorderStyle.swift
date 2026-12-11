public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BorderStyle: Property {

        case all(LineStyle)

        case verticalHorizontal(LineStyle, LineStyle)

        case topHorizontalBottom(LineStyle, LineStyle, LineStyle)

        case topRightBottomLeft(LineStyle, LineStyle, LineStyle, LineStyle)

        case global(Global)

        public init(_ style: LineStyle) {
            self = .all(style)
        }

        public init(_ vertical: LineStyle, _ horizontal: LineStyle) {
            self = .verticalHorizontal(vertical, horizontal)
        }

        public init(_ top: LineStyle, _ horizontal: LineStyle, _ bottom: LineStyle) {
            self = .topHorizontalBottom(top, horizontal, bottom)
        }

        public init(_ top: LineStyle, _ right: LineStyle, _ bottom: LineStyle, _ left: LineStyle) {
            self = .topRightBottomLeft(top, right, bottom, left)
        }
    }
}

extension W3C.CSS.BorderStyle: CustomStringConvertible {

    public var description: String {
        switch self {
        case .all(let style):
            return style.description

        case .verticalHorizontal(let vertical, let horizontal):
            return "\(vertical.description) \(horizontal.description)"

        case .topHorizontalBottom(let top, let horizontal, let bottom):
            return "\(top.description) \(horizontal.description) \(bottom.description)"

        case .topRightBottomLeft(let top, let right, let bottom, let left):
            return
                "\(top.description) \(right.description) \(bottom.description) \(left.description)"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.BorderStyle {
    public static let property: String = "border-style"

    public static let `default` = W3C.CSS.BorderStyle(.none)

    public static let none = W3C.CSS.BorderStyle(.none)

    public static let hidden = W3C.CSS.BorderStyle(.hidden)

    public static let solid = W3C.CSS.BorderStyle(.solid)

    public static let dotted = W3C.CSS.BorderStyle(.dotted)

    public static let dashed = W3C.CSS.BorderStyle(.dashed)

    public static let double = W3C.CSS.BorderStyle(.double)

    public static let groove = W3C.CSS.BorderStyle(.groove)

    public static let ridge = W3C.CSS.BorderStyle(.ridge)

    public static let inset = W3C.CSS.BorderStyle(.inset)

    public static let outset = W3C.CSS.BorderStyle(.outset)
}
