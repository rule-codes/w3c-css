public import W3C_CSS_Images
public import W3C_CSS_Positioning
public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS.Mask.RepeatStyle {
    public enum Value: String, Sendable {
        case `repeat`
        case space
        case round
        case noRepeat = "no-repeat"
    }
}
