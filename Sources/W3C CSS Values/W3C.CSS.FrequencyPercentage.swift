public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public enum FrequencyPercentage: Sendable, Hashable, PercentageConvertible {

        case frequency(Frequency)

        case percentage(Percentage)
    }
}

extension W3C.CSS.FrequencyPercentage {

    public static func hz(_ number: W3C.CSS.Number) -> W3C.CSS.FrequencyPercentage {
        return .frequency(.hz(number))
    }

    public static func khz(_ number: W3C.CSS.Number) -> W3C.CSS.FrequencyPercentage {
        return .frequency(.khz(number))
    }
}

extension W3C.CSS.FrequencyPercentage: CustomStringConvertible {

    public var description: String {
        switch self {
        case .frequency(let frequency):
            return frequency.description

        case .percentage(let percentage):
            return percentage.description
        }
    }
}
