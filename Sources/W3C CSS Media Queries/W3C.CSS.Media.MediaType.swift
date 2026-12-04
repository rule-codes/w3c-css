public import W3C_CSS_Shared
import W3C_CSS_Syntax
import W3C_CSS_Values

extension W3C.CSS.Media {
    public enum MediaType: String, Hashable, Sendable {

        case all

        case print

        case screen
    }
}
