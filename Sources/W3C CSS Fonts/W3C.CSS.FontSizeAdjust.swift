public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum FontSizeAdjust: Property {

        case none

        case value(Double)

        case fromFont

        case metric(Metric, ValueOrFromFont)

        case global(Global)
    }
}

extension W3C.CSS.FontSizeAdjust {
    public static let property: String = "font-size-adjust"

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .value(let number):
            return String(number)

        case .fromFont:
            return "from-font"

        case .metric(let metric, let value):
            return "\(metric.description) \(value.description)"

        case .global(let value):
            return value.description
        }
    }
}

extension W3C.CSS.FontSizeAdjust.Metric {
    public var description: String {
        return rawValue
    }
}

extension W3C.CSS.FontSizeAdjust.ValueOrFromFont {
    public var description: String {
        switch self {
        case .value(let number):
            return String(number)

        case .fromFont:
            return "from-font"
        }
    }
}
