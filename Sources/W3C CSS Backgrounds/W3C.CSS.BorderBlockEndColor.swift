public import W3C_CSS
public import W3C_CSS_Color
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BorderBlockEndColor: Property, ColorConvertible {

        case color(W3C.CSS.Color)

        case global(Global)

        public init(_ color: W3C.CSS.Color) {
            self = .color(color)
        }
    }
}

extension W3C.CSS.BorderBlockEndColor {
    public static let property: String = "border-block-end-color"
}

extension W3C.CSS.BorderBlockEndColor: CustomStringConvertible {

    public var description: String {
        switch self {
        case .color(let color):
            return color.description

        case .global(let global):
            return global.description
        }
    }
}
