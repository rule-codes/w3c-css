public import W3C_CSS_Color
public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS.WebkitTextStroke {
    public enum StrokeWidth: Sendable, Hashable, CustomStringConvertible {

        case thin

        case medium

        case thick

        case length(W3C.CSS.Length)
    }
}
