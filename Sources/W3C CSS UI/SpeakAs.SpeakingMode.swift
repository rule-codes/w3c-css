public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.SpeakAs {
    @frozen public enum SpeakingMode: Sendable, Hashable, CustomStringConvertible {

        case normal

        case spellOut
    }
}
