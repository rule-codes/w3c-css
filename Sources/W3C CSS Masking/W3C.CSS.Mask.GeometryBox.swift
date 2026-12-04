public import W3C_CSS_Images
public import W3C_CSS_Positioning
public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS.Mask {
    public enum GeometryBox: Sendable, Hashable {

        case contentBox

        case paddingBox

        case borderBox

        case marginBox

        case fillBox

        case strokeBox

        case viewBox

        case noClip
    }
}
