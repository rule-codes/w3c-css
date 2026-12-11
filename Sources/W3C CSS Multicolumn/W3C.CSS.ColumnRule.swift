public import W3C_CSS
public import W3C_CSS_Backgrounds
import W3C_CSS_Color
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum ColumnRule: Property, LineStyleConvertible {

        case full(LineStyle, BorderWidth.Width, W3C.CSS.Color?)

        case styleWidth(LineStyle, BorderWidth.Width)

        case styleColor(LineStyle, W3C.CSS.Color)

        case lineStyle(LineStyle)

        case global(Global)
    }
}

extension W3C.CSS.ColumnRule {
    public static let property: String = "column-rule"

    public static func rule(
        _ style: W3C.CSS.LineStyle,
        _ width: W3C.CSS.BorderWidth.Width,
        _ color: W3C.CSS.Color? = nil
    ) -> W3C.CSS.ColumnRule {
        return .full(style, width, color)
    }

    public static func rule(_ style: W3C.CSS.LineStyle, _ width: W3C.CSS.BorderWidth.Width) -> W3C.CSS.ColumnRule {
        return .styleWidth(style, width)
    }

    public static func rule(_ style: W3C.CSS.LineStyle, _ color: W3C.CSS.Color) -> W3C.CSS.ColumnRule {
        return .styleColor(style, color)
    }

    public static func rule(_ lineStyle: W3C.CSS.LineStyle) -> W3C.CSS.ColumnRule {
        return .lineStyle(lineStyle)
    }

    public var description: String {
        switch self {
        case .full(let style, let width, let color):
            guard let color else {
                return "\(style.description) \(width.description)"
            }
            return "\(style.description) \(width.description) \(color.description)"

        case .styleWidth(let style, let width):
            return "\(style.description) \(width.description)"

        case .styleColor(let style, let color):
            return "\(style.description) \(color.description)"

        case .lineStyle(let lineStyle):
            return lineStyle.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.ColumnRule {

    public static let thin = W3C.CSS.ColumnRule.styleWidth(.solid, .thin)

    public static let medium = W3C.CSS.ColumnRule.styleWidth(.solid, .medium)

    public static let thick = W3C.CSS.ColumnRule.styleWidth(.solid, .thick)
}
