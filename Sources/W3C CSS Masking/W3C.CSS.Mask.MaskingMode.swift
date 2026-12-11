public import W3C_CSS
import W3C_CSS_Images
import W3C_CSS_Positioning
import W3C_CSS_Values

extension W3C.CSS.Mask {
    @frozen public enum MaskingMode: Sendable, Hashable {

        case alpha

        case luminance

        case matchSource
    }
}
