public import W3C_CSS_Images
public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS.WebkitMaskBoxImage.EdgeOffset {
    public enum OffsetValue: Sendable, Hashable, CustomStringConvertible {

        case number(Int)

        case length(W3C.CSS.Length)

        case percentage(W3C.CSS.Percentage)
    }
}
