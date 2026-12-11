public import W3C_CSS
public import W3C_CSS_Color
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public indirect enum Stroke: Property, ColorConvertible {

        case none

        case contextStroke

        case color(W3C.CSS.Color)

        case url(W3C.CSSOM.Url)

        case urlWithFallback(url: W3C.CSSOM.Url, fallback: Stroke = .none)

        case global(Global)
    }
}

extension W3C.CSS.Stroke {
    public static let property: String = "stroke"

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .contextStroke:
            return "context-stroke"

        case .color(let color):
            return color.description

        case .url(let url):
            return url.description

        case .urlWithFallback(let url, let fallback):
            return "\(url) \(fallback)"

        case .global(let value):
            return value.description
        }
    }
}
