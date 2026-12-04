public import W3C_CSS_Shared
import W3C_CSS_Syntax
import W3C_CSS_Values

extension W3C.CSS.Media {
    public enum Contrast: String, Hashable, Sendable {
        case more
        case less
        case custom
        case noPreference = "no-preference"
    }
}
