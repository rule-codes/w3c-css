public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BorderBlockEnd: Property {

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

extension W3C.CSS.BorderBlockEnd {
    public static let property: String = "border-block-end"
}

extension W3C.CSS.BorderBlockEnd: CustomStringConvertible {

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

extension W3C.CSS.BorderBlockEnd: W3C.CSS.LineStyleConvertible {
    public static func lineStyle(_ lineStyle: W3C.CSS.LineStyle) -> W3C.CSS.BorderBlockEnd {
        .init(style: lineStyle)
    }
}

extension W3C.CSS.BorderBlockEnd {

    public static func thin(_ style: W3C.CSS.LineStyle) -> W3C.CSS.BorderBlockEnd {
        .properties(width: .thin, style: style)
    }

    public static func medium(_ style: W3C.CSS.LineStyle) -> W3C.CSS.BorderBlockEnd {
        .properties(width: .medium, style: style)
    }

    public static func thick(_ style: W3C.CSS.LineStyle) -> W3C.CSS.BorderBlockEnd {
        .properties(width: .thick, style: style)
    }
}
