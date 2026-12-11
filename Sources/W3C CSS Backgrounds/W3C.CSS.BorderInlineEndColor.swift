public import W3C_CSS
public import W3C_CSS_Color
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BorderInlineEndColor: Property, ColorConvertible {

        case color(W3C.CSS.Color)

        case global(Global)

        public init(_ color: W3C.CSS.Color) {
            self = .color(color)
        }
    }
}

extension W3C.CSS.BorderInlineEndColor {
    public static let property: String = "border-inline-end-color"
}

extension W3C.CSS.BorderInlineEndColor: CustomStringConvertible {

    public var description: String {
        switch self {
        case .color(let color):
            return color.description

        case .global(let global):
            return global.description
        }
    }
}
