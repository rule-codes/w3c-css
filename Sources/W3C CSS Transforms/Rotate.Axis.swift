public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.Rotate {
    @frozen public enum Axis: String, Sendable, Hashable {

        case x

        case y

        case z
    }
}
