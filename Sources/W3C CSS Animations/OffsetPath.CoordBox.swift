public import W3C_CSS
import W3C_CSS_Masking
import W3C_CSS_Values

extension W3C.CSS.OffsetPath {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum CoordBox: Sendable, Hashable {

        case borderBox

        case paddingBox

        case contentBox

        case fillBox

        case strokeBox

        case viewBox
    }
}
