public import W3C_CSS_Images
public import W3C_CSS_Positioning
public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS.Mask {
    public enum Position: Sendable, Hashable {

        case keywords(Horizontal, Vertical)

        case custom(W3C.CSS.LengthPercentage, W3C.CSS.LengthPercentage)

        case center

        case top

        case bottom

        case left

        case right
    }
}
