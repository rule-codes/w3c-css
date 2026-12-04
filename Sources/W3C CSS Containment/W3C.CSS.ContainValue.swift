public import W3C_CSS_Shared
import W3C_CSS_Values

extension W3C.CSS {
    public enum ContainValue: Sendable, Hashable, CustomStringConvertible {

        case size

        case inlineSize

        case layout

        case style

        case paint
    }
}
