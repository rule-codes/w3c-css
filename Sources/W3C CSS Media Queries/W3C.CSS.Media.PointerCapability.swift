public import W3C_CSS
import W3C_CSS_Syntax
import W3C_CSS_Values

extension W3C.CSS.Media {
    @frozen public enum PointerCapability: String, Hashable, Sendable {
        case none
        case coarse
        case fine
    }
}
