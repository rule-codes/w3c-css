public import W3C_CSS
import W3C_CSS_Images
import W3C_CSS_Positioning
public import W3C_CSS_Values

extension W3C.CSS.Mask {
    @frozen public enum Size: Sendable, Hashable {

        case dimensions(W3C.CSS.LengthPercentage, W3C.CSS.LengthPercentage)

        case cover

        case contain

        case auto
    }
}
