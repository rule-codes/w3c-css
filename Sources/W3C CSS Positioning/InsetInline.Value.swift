public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS.InsetInline {
    public enum Value: Hashable, Sendable {

        case auto

        case lengthPercentage(W3C.CSS.LengthPercentage)
    }
}
