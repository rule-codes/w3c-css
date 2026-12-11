public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS.Color {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum Property: W3C.CSS.Property, W3C.CSS.ColorConvertible {

        case color(W3C.CSS.Color)

        case global(W3C.CSS.Global)
    }
}

extension W3C.CSS.Color.Property: CustomStringConvertible {
    public var description: String {
        switch self {
        case .color(let color):
            return color.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.Color.Property {
    public static let property: String = "color"

    public static let currentColor: W3C.CSS.Color.Property = .color(.currentColor)
}
