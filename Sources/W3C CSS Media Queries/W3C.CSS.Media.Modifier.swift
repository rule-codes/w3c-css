public import W3C_CSS_Shared
public import W3C_CSS_Syntax
public import W3C_CSS_Values

extension W3C.CSS.Media {
    public enum Modifier: String, Sendable, Hashable {
        case not
        case only
    }
}
