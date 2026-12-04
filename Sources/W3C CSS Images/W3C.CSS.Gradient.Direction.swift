public import W3C
public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS.Gradient {
    public enum Direction: Sendable, Hashable, W3C.CSS.AngleConvertible {

        case angle(W3C.CSS.Angle)

        case to(Side)
    }
}
