public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS.BorderImage.Outset {
    public enum OutsetValue: Sendable, Hashable, CustomStringConvertible, W3C.CSS.LengthConvertible {

        case number(W3C.CSS.Number)

        case length(W3C.CSS.Length)
    }
}
