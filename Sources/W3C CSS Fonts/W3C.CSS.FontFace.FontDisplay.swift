public import W3C_CSS_Shared
public import W3C_CSS_Syntax
public import W3C_CSS_Values

extension W3C.CSS.FontFace {
    public enum FontDisplay: String, Hashable, Sendable {

        case auto

        case block

        case swap

        case fallback

        case optional
    }
}
