public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum FloodColor: Property, ColorConvertible {

        case color(W3C.CSS.Color)

        case currentColor

        case global(Global)
    }
}

extension W3C.CSS.FloodColor {
    public static let property: String = "flood-color"
}

extension W3C.CSS.FloodColor: CustomStringConvertible {
    public var description: String {
        switch self {
        case .color(let color):
            return color.description

        case .currentColor:
            return "currentcolor"

        case .global(let value):
            return value.description
        }
    }
}
