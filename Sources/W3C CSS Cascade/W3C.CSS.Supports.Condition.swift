public import W3C_CSS_Selectors
public import W3C_CSS_Shared
public import W3C_CSS_Syntax

extension W3C.CSS.Supports {
    public indirect enum Condition: Sendable, Hashable {
        case declaration(W3C.CSS.Declaration)
        case selector(W3C.CSS.Selector)
        case fontTech(FontTechnology)
        case fontFormat(FontFormat)
        case not(Condition)
        case and([Condition])
        case or([Condition])
    }
}
