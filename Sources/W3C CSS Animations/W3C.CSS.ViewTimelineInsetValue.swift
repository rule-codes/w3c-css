public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS {
    public enum ViewTimelineInsetValue: Sendable, Hashable {

        case auto

        case length(Length)

        case percentage(Percentage)
    }
}
