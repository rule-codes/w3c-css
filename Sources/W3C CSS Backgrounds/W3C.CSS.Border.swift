public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum Border: Property {

        case properties(width: BorderWidth? = nil, style: LineStyle? = nil, color: Color? = nil)

        case global(Global)

        public init(
            width: BorderWidth? = nil,
            style: LineStyle? = nil,
            color: Color? = nil
        ) {
            self = .properties(width: width, style: style, color: color)
        }
    }
}

extension W3C.CSS.Border {
    public static let property: String = "border"
}

extension W3C.CSS.Border: CustomStringConvertible {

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

            return parts.isEmpty ? "none" : parts.joined(separator: " ")

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.Border {

    public static let none = W3C.CSS.Border.properties(style: W3C.CSS.LineStyle.none)

    public static let hidden = W3C.CSS.Border.properties(style: .hidden)

    public static let solid = W3C.CSS.Border.properties(style: .solid)

    public static let dotted = W3C.CSS.Border.properties(style: .dotted)

    public static let dashed = W3C.CSS.Border.properties(style: .dashed)

    public static let double = W3C.CSS.Border.properties(style: .double)

    public static let groove = W3C.CSS.Border.properties(style: .groove)

    public static let ridge = W3C.CSS.Border.properties(style: .ridge)

    public static let inset = W3C.CSS.Border.properties(style: .inset)

    public static let outset = W3C.CSS.Border.properties(style: .outset)

    public static func thin(_ style: W3C.CSS.LineStyle) -> W3C.CSS.Border {
        .properties(width: .thin, style: style)
    }

    public static func medium(_ style: W3C.CSS.LineStyle) -> W3C.CSS.Border {
        .properties(width: .medium, style: style)
    }

    public static func thick(_ style: W3C.CSS.LineStyle) -> W3C.CSS.Border {
        .properties(width: .thick, style: style)
    }
}
