public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    @frozen public enum LightingColor: Property, ColorConvertible {

        case color(W3C.CSS.Color)

        case global(Global)
    }
}

extension W3C.CSS.LightingColor {
    public static let property: String = "lighting-color"
}

extension W3C.CSS.LightingColor: CustomStringConvertible {
    public var description: String {
        switch self {
        case .color(let color):
            return color.description

        case .global(let global):
            return global.description
        }
    }
}
