public import W3C_CSS_Images
public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS.MaskBorder.Width {
    public enum WidthValue: Sendable, Hashable, CustomStringConvertible,
        W3C.CSS.LengthPercentageConvertible
    {

        case auto

        case number(W3C.CSS.Number)

        case lengthPercentage(W3C.CSS.LengthPercentage)
    }
}
