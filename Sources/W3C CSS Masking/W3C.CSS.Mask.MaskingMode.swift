public import W3C_CSS_Images
public import W3C_CSS_Positioning
public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS.Mask {
    public enum MaskingMode: Sendable, Hashable {

        case alpha

        case luminance

        case matchSource
    }
}
