public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.MarginTrim {
    @frozen public enum Edge: String, Sendable, Hashable, CaseIterable {

        case blockStart = "block-start"

        case blockEnd = "block-end"

        case inlineStart = "inline-start"

        case inlineEnd = "inline-end"
    }
}
