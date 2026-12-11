public import W3C_CSS
public import W3C_CSS_Color
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum CaretColor: Property, ColorConvertible {

        case auto

        case color(W3C.CSS.Color)

        case global(Global)
    }
}

extension W3C.CSS.CaretColor: CustomStringConvertible {
    public static let property: String = "caret-color"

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

extension W3C.CSS.CaretColor {

    public static let transparent: W3C.CSS.CaretColor = .color(.transparent)

    public static let currentColor: W3C.CSS.CaretColor = .color(.currentColor)
}
