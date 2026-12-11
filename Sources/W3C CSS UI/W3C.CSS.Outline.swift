public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum Outline: Property {

        case style(OutlineStyle)

        case styleColor(OutlineStyle, OutlineColor)

        case widthStyle(OutlineWidth, OutlineStyle)

        case widthStyleColor(OutlineWidth, OutlineStyle, OutlineColor)

        case global(Global)
    }
}

extension W3C.CSS.Outline: CustomStringConvertible {
    public static let property: String = "outline"

    public static let none: W3C.CSS.Outline = .style(.none)

    public var description: String {
        switch self {
        case .style(let style):
            return style.description

        case .styleColor(let style, let color):
            return "\(style) \(color)"

        case .widthStyle(let width, let style):
            return "\(width) \(style)"

        case .widthStyleColor(let width, let style, let color):
            return "\(width) \(style) \(color)"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.Outline {

    public static func outline(
        _ width: W3C.CSS.OutlineWidth? = nil,
        _ style: W3C.CSS.OutlineStyle,
        _ color: W3C.CSS.OutlineColor? = nil
    ) -> Self {
        return if let width, let color {
            .widthStyleColor(width, style, color)
        } else if let width {
            .widthStyle(width, style)
        } else if let color {
            .styleColor(style, color)
        } else {
            .style(style)
        }
    }

    public static func solid(_ width: W3C.CSS.OutlineWidth, _ color: W3C.CSS.OutlineColor) -> Self {
        .widthStyleColor(width, .solid, color)
    }

    public static func dashed(_ width: W3C.CSS.OutlineWidth, _ color: W3C.CSS.OutlineColor) -> Self {
        .widthStyleColor(width, .dashed, color)
    }

    public static func dotted(_ width: W3C.CSS.OutlineWidth, _ color: W3C.CSS.OutlineColor) -> Self {
        .widthStyleColor(width, .dotted, color)
    }

    public static func double(_ width: W3C.CSS.OutlineWidth, _ color: W3C.CSS.OutlineColor) -> Self {
        .widthStyleColor(width, .double, color)
    }
}
