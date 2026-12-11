public import W3C_CSS
import W3C_CSS_Color
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum WebkitTextStroke: Property {

        case stroke(width: StrokeWidth? = nil, color: StrokeColor? = nil)

        case global(Global)
    }
}

extension W3C.CSS.WebkitTextStroke {
    public static let property: String = "-webkit-text-stroke"

    public static func width(_ width: StrokeWidth) -> W3C.CSS.WebkitTextStroke {
        .stroke(width: width)
    }

    public static func color(_ color: W3C.CSS.Color) -> W3C.CSS.WebkitTextStroke {
        .stroke(color: .color(color))
    }

    public static func stroke(_ width: StrokeWidth, _ color: StrokeColor) -> W3C.CSS.WebkitTextStroke {
        .stroke(width: width, color: color)
    }

    public var description: String {
        switch self {
        case .stroke(let width, let color):
            var parts: [String] = []

            if let width {
                parts.append(width.description)
            }

            if let color {
                parts.append(color.description)
            }

            return parts.isEmpty ? "initial" : parts.joined(separator: " ")

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.WebkitTextStroke.StrokeWidth {
    public var description: String {
        switch self {
        case .thin:
            return "thin"

        case .medium:
            return "medium"

        case .thick:
            return "thick"

        case .length(let length):
            return length.description
        }
    }
}

extension W3C.CSS.WebkitTextStroke.StrokeColor {
    public var description: String {
        switch self {
        case .color(let color):
            return color.description

        case .currentColor:
            return "currentColor"
        }
    }
}
