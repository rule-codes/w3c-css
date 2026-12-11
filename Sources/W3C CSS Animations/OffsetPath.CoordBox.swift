public import W3C_CSS
import W3C_CSS_Masking
import W3C_CSS_Values

extension W3C.CSS.OffsetPath {
    @frozen public enum CoordBox: Sendable, Hashable {

        case borderBox

        case paddingBox

        case contentBox

        case fillBox

        case strokeBox

        case viewBox
    }
}
