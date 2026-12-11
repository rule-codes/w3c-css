public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    @frozen public enum TextDecorationLineValue: Sendable, Hashable, CustomStringConvertible {

        case none

        case underline

        case overline

        case lineThrough

        case blink

        case spellingError

        case grammarError
    }
}
