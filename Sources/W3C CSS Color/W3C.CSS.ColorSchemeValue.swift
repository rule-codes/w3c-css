public import W3C_CSS_Shared
import W3C_CSS_Values

extension W3C.CSS {
    public enum ColorSchemeValue: Sendable, Hashable, CustomStringConvertible {

        case light

        case dark

        case custom(W3C.CSSOM.String)
    }
}
