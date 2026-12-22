public import W3C_CSS
public import W3C_CSS_Color
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum WebkitTapHighlightColor: Property, ColorConvertible {

        case color(W3C.CSS.Color)

        case transparent

        case global(Global)
    }
}

extension W3C.CSS.WebkitTapHighlightColor {
    public static let property: String = "-webkit-tap-highlight-color"

    public var description: String {
        switch self {
        case .color(let color):
            return color.description

        case .transparent:
            return "transparent"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.WebkitTapHighlightColor {

    public static let `default` = W3C.CSS.WebkitTapHighlightColor.color(.named(.black))

    public static func alpha(
        _ color: W3C.CSS.Color,
        opacity: Double
    ) -> W3C.CSS.WebkitTapHighlightColor {

        let clampedOpacity = Swift.max(0, Swift.min(1, opacity))

        switch color {
        case .rgb(let r, let g, let b), .rgba(let r, let g, let b, _):
            return .color(.rgba(r, g, b, clampedOpacity))

        default:
            return .color(.mix(in: .rectangular(.srgb), color, clampedOpacity * 100, with: .transparent))
        }
    }
}
