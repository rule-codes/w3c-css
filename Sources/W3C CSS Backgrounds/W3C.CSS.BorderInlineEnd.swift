public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BorderInlineEnd: Property {

        case properties(width: BorderWidth.Width?, style: LineStyle?, color: Color?)

        case global(Global)
    }
}

extension W3C.CSS.BorderInlineEnd {
    public static let property: String = "border-inline-end"
}

extension W3C.CSS.BorderInlineEnd {

    public static func style(_ style: W3C.CSS.LineStyle) -> W3C.CSS.BorderInlineEnd {
        .properties(width: nil, style: style, color: nil)
    }

    public static func all(
        _ width: W3C.CSS.BorderWidth.Width,
        _ style: W3C.CSS.LineStyle,
        _ color: W3C.CSS.Color
    ) -> W3C.CSS.BorderInlineEnd {
        .properties(width: width, style: style, color: color)
    }
}

extension W3C.CSS.BorderInlineEnd {

    public init(_ style: W3C.CSS.LineStyle) {
        self = .style(style)
    }

    public init(_ width: W3C.CSS.BorderWidth.Width, _ style: W3C.CSS.LineStyle, _ color: W3C.CSS.Color) {
        self = .all(width, style, color)
    }

    public init(width: W3C.CSS.BorderWidth.Width? = nil, style: W3C.CSS.LineStyle? = nil, color: W3C.CSS.Color? = nil) {
        self = .properties(width: width, style: style, color: color)
    }
}

extension W3C.CSS.BorderInlineEnd: CustomStringConvertible {

    public var description: String {
        switch self {
        case .properties(let width, let style, let color):
            var parts: [String] = []

            if let width {
                parts.append(width.description)
            }

            if let style {
                parts.append(style.description)
            }

            if let color {
                parts.append(color.description)
            }

            return parts.joined(separator: " ")

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.BorderInlineEnd {

    public static let none = W3C.CSS.BorderInlineEnd(.none)

    public static let hidden = W3C.CSS.BorderInlineEnd(.hidden)

    public static let solid = W3C.CSS.BorderInlineEnd(.solid)

    public static let dotted = W3C.CSS.BorderInlineEnd(.dotted)

    public static let dashed = W3C.CSS.BorderInlineEnd(.dashed)

    public static let double = W3C.CSS.BorderInlineEnd(.double)

    public static let groove = W3C.CSS.BorderInlineEnd(.groove)

    public static let ridge = W3C.CSS.BorderInlineEnd(.ridge)

    public static let inset = W3C.CSS.BorderInlineEnd(.inset)

    public static let outset = W3C.CSS.BorderInlineEnd(.outset)

}
