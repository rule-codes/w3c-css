public import W3C_CSS
public import W3C_CSS_Backgrounds
import W3C_CSS_Color
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum WebkitBorderBefore: Property {

        case properties(
            width: BorderWidth? = nil,
            style: LineStyle? = nil,
            color: W3C.CSS.Color? = nil
        )

        case global(Global)

        public init(
            width: BorderWidth? = nil,
            style: LineStyle? = nil,
            color: W3C.CSS.Color? = nil
        ) {
            self = .properties(width: width, style: style, color: color)
        }
    }
}

extension W3C.CSS.WebkitBorderBefore: CustomStringConvertible {
    public static let property: String = "-webkit-border-before"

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

extension W3C.CSS.WebkitBorderBefore: W3C.CSS.LineStyleConvertible {
    public static func lineStyle(_ lineStyle: W3C.CSS.LineStyle) -> W3C.CSS.WebkitBorderBefore {
        .properties(style: lineStyle)
    }
}

extension W3C.CSS.WebkitBorderBefore {

    public static func thin(_ style: W3C.CSS.LineStyle) -> W3C.CSS.WebkitBorderBefore {
        .properties(width: .thin, style: style)
    }

    public static func medium(_ style: W3C.CSS.LineStyle) -> W3C.CSS.WebkitBorderBefore {
        .properties(width: .medium, style: style)
    }

    public static func thick(_ style: W3C.CSS.LineStyle) -> W3C.CSS.WebkitBorderBefore {
        .properties(width: .thick, style: style)
    }
}
