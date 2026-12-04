public import W3C_CSS_Shared
import W3C_CSS_Values

extension W3C.CSS {
    public enum HyphenLimit: Sendable, Hashable, CustomStringConvertible {
        case auto
        case value(Int)
    }
}
