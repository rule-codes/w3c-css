public import W3C_CSS_Shared
public import W3C_CSS_Syntax
public import W3C_CSS_Values

extension W3C.CSS.Media {
    /// A media condition: features joined by `and`, `or` and `not`, nested as they are meant.
    public indirect enum Condition: Sendable, Hashable {
        case feature(String, String? = nil)
        case not(Condition)
        case and([Condition])
        case or([Condition])
    }
}
