public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS.BorderWidth {
    public enum Width: Sendable, Hashable, CustomStringConvertible, W3C.CSS.LengthConvertible {

        case thin

        case medium

        case thick

        case length(W3C.CSS.Length)
    }
}
