public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS {
    public enum ClipValue: Sendable, Hashable, LengthConvertible {

        case length(Length)

        case auto
    }
}
