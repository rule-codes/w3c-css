public import W3C_CSS
import W3C_CSS_Text
import W3C_CSS_Values

extension W3C.CSS.Font {
    @frozen public enum Variant: String, Sendable, Hashable {

        case normal

        case smallCaps = "small-caps"
    }
}
