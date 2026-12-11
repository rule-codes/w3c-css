public import W3C_CSS
import W3C_CSS_Syntax
import W3C_CSS_Values

extension W3C.CSS.Media {
    @frozen public enum ForcedColors: String, Hashable, Sendable {
        case active
        case none
    }
}
