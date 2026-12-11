public import W3C_CSS
import W3C_CSS_Syntax
import W3C_CSS_Values

extension W3C.CSS.FontFace {
    @frozen public enum FontDisplay: String, Hashable, Sendable {

        case auto

        case block

        case swap

        case fallback

        case optional
    }
}
