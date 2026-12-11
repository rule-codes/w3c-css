public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum GridAutoRows: Property, LengthPercentageConvertible {

        case auto

        case lengthPercentage(LengthPercentage)

        case fr(Double)

        case minContent

        case maxContent

        case minMax(MinMaxValue, MinMaxValue)

        case fitContent(LengthPercentage)

        case multiple([GridAutoRows])

        case global(Global)
    }
}

extension W3C.CSS.GridAutoRows {
    public static let property: String = "grid-auto-rows"

    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .lengthPercentage(let lengthPercentage):
            return lengthPercentage.description

        case .fr(let value):
            return "\(value.formatted(Formatter.Number()))fr"

        case .minContent:
            return "min-content"

        case .maxContent:
            return "max-content"

        case .minMax(let min, let max):
            return "minmax(\(min), \(max))"

        case .fitContent(let value):
            return "fit-content(\(value))"

        case .multiple(let tracks):
            return W3C.CSS.Serialization.joined(tracks, separator: " ")

        case .global(let value):
            return value.description
        }
    }
}
