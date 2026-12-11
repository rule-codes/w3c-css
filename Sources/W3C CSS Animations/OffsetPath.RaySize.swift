public import W3C_CSS
import W3C_CSS_Masking
import W3C_CSS_Values

extension W3C.CSS.OffsetPath {
    @frozen public enum RaySize: Sendable, Hashable {

        case closestSide

        case closestCorner

        case farthestSide

        case farthestCorner

        case sides
    }
}
