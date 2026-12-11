public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    @frozen public enum HangingPunctuationOption: String, Sendable, Hashable, CaseIterable {

        case first

        case last

        case allowEnd = "allow-end"
    }
}
