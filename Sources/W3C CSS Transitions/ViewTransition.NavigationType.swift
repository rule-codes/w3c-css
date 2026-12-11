public import W3C_CSS
import W3C_CSS_Syntax
import W3C_CSS_Values

extension W3C.CSS.ViewTransition {
    @frozen public enum NavigationType: String, Hashable, Sendable {

        case auto

        case none
    }
}
