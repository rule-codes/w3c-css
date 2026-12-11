public import W3C_CSS
import W3C_CSS_Syntax
import W3C_CSS_Values

extension W3C.CSS.Media {
    @frozen public enum ScriptingState: String, Hashable, Sendable {
        case enabled
        case initialOnly = "initial-only"
        case none
    }
}
