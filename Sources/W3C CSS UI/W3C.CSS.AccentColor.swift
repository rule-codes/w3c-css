public import W3C_CSS
public import W3C_CSS_Color
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum AccentColor: Property, ColorConvertible {

        case auto

        case color(W3C.CSS.Color)

        case global(Global)
    }
}

extension W3C.CSS.AccentColor {
    public static let property: String = "accent-color"

    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .color(let color):
            return color.description

        case .global(let global):
            return global.description
        }
    }
}
