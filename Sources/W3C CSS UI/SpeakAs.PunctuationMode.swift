public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.SpeakAs {
    @frozen public enum PunctuationMode: String, Sendable, Hashable, CustomStringConvertible {

        case auto

        case literalPunctuation = "literal-punctuation"

        case noPunctuation = "no-punctuation"
    }
}
