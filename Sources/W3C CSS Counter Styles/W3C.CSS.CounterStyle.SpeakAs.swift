public import W3C_CSS
import W3C_CSS_Syntax

extension W3C.CSS.CounterStyle {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum SpeakAs: CustomStringConvertible, Hashable, Sendable {

        case auto

        case bullets

        case numbers

        case words

        case spellOut

        case counterStyle(String)
    }
}

extension W3C.CSS.CounterStyle.SpeakAs {
    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .bullets:
            return "bullets"

        case .numbers:
            return "numbers"

        case .words:
            return "words"

        case .spellOut:
            return "spell-out"

        case .counterStyle(let name):
            return W3C.CSSOM.Ident(name).description
        }
    }
}
