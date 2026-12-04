public import W3C_CSS_Images
public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS.MaskBorder.Repeat {
    public enum RepeatValue: Sendable, Hashable {

        case stretch

        case `repeat`

        case round

        case space
    }
}
