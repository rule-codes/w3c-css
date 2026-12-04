public import W3C_CSS_Images
import W3C_CSS_Positioning
public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS.Mask {
    public enum MaskReference: Sendable, Hashable, CustomStringConvertible {

        case none

        case url(W3C.CSSOM.Url)

        /// Any image: a gradient, or an image held in a custom property.
        case image(W3C.CSS.Image)
    }
}
