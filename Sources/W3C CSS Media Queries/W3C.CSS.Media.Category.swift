public import W3C_CSS
import W3C_CSS_Syntax
import W3C_CSS_Values

extension W3C.CSS.Media {
    @frozen public enum Category: String, Hashable, Sendable {

        case all

        case print

        case screen
    }
}
