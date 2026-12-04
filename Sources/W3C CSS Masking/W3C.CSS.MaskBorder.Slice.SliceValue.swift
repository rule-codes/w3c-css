public import W3C_CSS_Images
public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS.MaskBorder.Slice {
    public enum SliceValue: Sendable, Hashable, CustomStringConvertible {

        case number(W3C.CSS.Number)

        case percentage(W3C.CSS.Percentage)
    }
}
