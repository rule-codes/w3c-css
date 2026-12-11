public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.OverscrollBehavior {
    @frozen public enum Value: String, Sendable, Hashable {

        case auto

        case contain

        case none
    }
}
