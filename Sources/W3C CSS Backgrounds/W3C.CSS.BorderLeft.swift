public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BorderLeft: Property {

        case properties(width: BorderWidth.Width?, style: LineStyle?, color: Color?)

        case global(Global)
    }
}

extension W3C.CSS.BorderLeft {
    public static let property: String = "border-left"

    public static func style(_ style: W3C.CSS.LineStyle) -> W3C.CSS.BorderLeft {
        .properties(width: nil, style: style, color: nil)
    }

    public static func all(
        _ width: W3C.CSS.BorderWidth.Width,
        _ style: W3C.CSS.LineStyle,
        _ color: W3C.CSS.Color
    ) -> W3C.CSS.BorderLeft {
        .properties(width: width, style: style, color: color)
    }
}

extension W3C.CSS.BorderLeft {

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

extension W3C.CSS.BorderLeft: CustomStringConvertible {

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

extension W3C.CSS.BorderLeft {

    public static let none = W3C.CSS.BorderLeft(.none)

    public static let hidden = W3C.CSS.BorderLeft(.hidden)

    public static let solid = W3C.CSS.BorderLeft(.solid)

    public static let dotted = W3C.CSS.BorderLeft(.dotted)

    public static let dashed = W3C.CSS.BorderLeft(.dashed)

    public static let double = W3C.CSS.BorderLeft(.double)

    public static let groove = W3C.CSS.BorderLeft(.groove)

    public static let ridge = W3C.CSS.BorderLeft(.ridge)

    public static let inset = W3C.CSS.BorderLeft(.inset)

    public static let outset = W3C.CSS.BorderLeft(.outset)

}
