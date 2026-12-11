public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    @frozen public enum EmphasisShape: String, Sendable, Hashable {

        case dot

        case circle

        case doubleCircle = "double-circle"

        case triangle

        case sesame
    }
}
