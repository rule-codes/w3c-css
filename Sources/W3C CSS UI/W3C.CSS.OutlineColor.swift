public import W3C_CSS
public import W3C_CSS_Color
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum OutlineColor: Property, ColorConvertible {

        case color(W3C.CSS.Color)

        case auto

        case global(Global)
    }
}

extension W3C.CSS.OutlineColor: CustomStringConvertible {
    public static let property: String = "outline-color"

    public var description: String {
        switch self {
        case .color(let color):
            return color.description

        case .auto:
            return "auto"

        case .global(let global):
            return global.description
        }
    }
}
