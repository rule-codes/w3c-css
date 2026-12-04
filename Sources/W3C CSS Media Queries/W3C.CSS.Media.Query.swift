public import W3C_CSS_Shared
public import W3C_CSS_Syntax
public import W3C_CSS_Values

extension W3C.CSS.Media {
    /// One media query: a media type, perhaps negated or marked `only`, with a condition; or a condition alone.
    public enum Query: Sendable, Hashable {
        case type(MediaType, Modifier? = nil, Condition? = nil)
        case condition(Condition)
    }
}
