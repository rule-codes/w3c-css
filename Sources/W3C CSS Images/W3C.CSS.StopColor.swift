public import W3C_CSS
public import W3C_CSS_Color
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum StopColor: Property, ColorConvertible {

        case color(W3C.CSS.Color)

        case global(Global)
    }
}

extension W3C.CSS.StopColor {
    public static let property: String = "stop-color"
}

extension W3C.CSS.StopColor: CustomStringConvertible {
    public var description: String {
        switch self {
        case .color(let color):
            return color.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.StopColor {

    public static let currentColor: W3C.CSS.StopColor = .color(.currentColor)
}
