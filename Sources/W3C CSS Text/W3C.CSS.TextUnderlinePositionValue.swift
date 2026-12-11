public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    @frozen public enum TextUnderlinePositionValue: Sendable, Hashable, CustomStringConvertible {

        case auto

        case fromFont

        case under

        case left

        case right
    }
}
