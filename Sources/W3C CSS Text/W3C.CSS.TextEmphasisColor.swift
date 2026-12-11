public import W3C_CSS
public import W3C_CSS_Color
public import W3C_CSS_Values

extension W3C.CSS {
    @frozen public enum TextEmphasisColor: Property, ColorConvertible {

        case color(W3C.CSS.Color)

        case global(Global)
    }
}

extension W3C.CSS.TextEmphasisColor {
    public static let property: String = "text-emphasis-color"
    public var description: String {
        switch self {
        case .color(let color):
            return color.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.TextEmphasisColor {

    public static var currentColor: W3C.CSS.TextEmphasisColor {
        .color(.currentColor)
    }
}
