public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum AnimationRangeValue: Sendable, Hashable, LengthPercentageConvertible {

        case normal

        case lengthPercentage(LengthPercentage)

        case namedRange(TimelineRangeName, Percentage? = nil)
    }
}
