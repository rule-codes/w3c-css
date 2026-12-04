public import W3C_CSS_Images
public import W3C_CSS_Positioning
public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS.Mask {
    public enum Size: Sendable, Hashable {

        case dimensions(W3C.CSS.LengthPercentage, W3C.CSS.LengthPercentage)

        case cover

        case contain

        case auto
    }
}
