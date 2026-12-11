public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public indirect enum GridTrackSize: Sendable, Hashable, CustomStringConvertible, LengthPercentageConvertible {

        case auto

        case fr(Double)

        case minContent

        case maxContent

        case minMax(MinMaxValue, MinMaxValue)

        case fitContent(LengthPercentage)

        case lengthPercentage(LengthPercentage)

        case `repeat`(Int, [GridTrackSize])
    }
}
