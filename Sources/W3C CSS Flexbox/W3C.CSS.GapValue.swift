public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    @frozen public enum GapValue: Sendable, Hashable {

        case normal

        case length(Length)

        case percentage(Percentage)
    }
}

extension W3C.CSS.GapValue: W3C.CSS.LengthConvertible, W3C.CSS.PercentageConvertible {}
