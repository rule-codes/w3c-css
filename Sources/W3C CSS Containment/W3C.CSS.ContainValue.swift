public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    @frozen public enum ContainValue: Sendable, Hashable, CustomStringConvertible {

        case size

        case inlineSize

        case layout

        case style

        case paint
    }
}
