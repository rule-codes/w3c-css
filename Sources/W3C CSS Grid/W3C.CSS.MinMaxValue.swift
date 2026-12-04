public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS {
    public enum MinMaxValue: Sendable, Hashable, CustomStringConvertible, LengthPercentageConvertible {

        case auto

        case fr(Double)

        case minContent

        case maxContent

        /// A length, a percentage, a calculation such as `min(280px, 100%)`, or a variable.
        case lengthPercentage(LengthPercentage)
    }
}
