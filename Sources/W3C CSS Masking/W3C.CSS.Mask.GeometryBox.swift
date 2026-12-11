public import W3C_CSS
import W3C_CSS_Images
import W3C_CSS_Positioning
import W3C_CSS_Values

extension W3C.CSS.Mask {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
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
