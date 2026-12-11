public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    @frozen public enum AnimationRangeValue: Sendable, Hashable, LengthPercentageConvertible {

        case normal

        case lengthPercentage(LengthPercentage)

        case namedRange(TimelineRangeName, Percentage? = nil)
    }
}
