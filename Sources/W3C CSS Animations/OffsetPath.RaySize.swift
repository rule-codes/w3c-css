public import W3C_CSS
import W3C_CSS_Masking
import W3C_CSS_Values

extension W3C.CSS.OffsetPath {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum RaySize: Sendable, Hashable {

        case closestSide

        case closestCorner

        case farthestSide

        case farthestCorner

        case sides
    }
}
