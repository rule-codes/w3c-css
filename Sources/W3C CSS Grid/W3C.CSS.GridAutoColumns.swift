public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS {
    public enum GridAutoColumns: Property, LengthPercentageConvertible {

        case auto

        case fr(Double)

        case minContent

        case maxContent

        case minMax(MinMaxValue, MinMaxValue)

        case fitContent(LengthPercentage)

        case multiple([GridAutoColumns])

        /// A length, a percentage, a calculation such as `min(640px, 86%)`, or a variable.
        case lengthPercentage(LengthPercentage)

        case global(Global)
    }
}

extension W3C.CSS.GridAutoColumns {
    public static let property: String = "grid-auto-columns"

    public var description: String {
        switch self {
        case .auto:
            return "auto"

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
            return tracks.map { $0.description }.joined(separator: " ")

        case .lengthPercentage(let value):
            return value.description

        case .global(let value):
            return value.description
        }
    }
}

extension W3C.CSS.MinMaxValue {
    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .fr(let value):
            return "\(value.formatted(Formatter.Number()))fr"

        case .minContent:
            return "min-content"

        case .maxContent:
            return "max-content"

        case .lengthPercentage(let value):
            return value.description
        }
    }
}
