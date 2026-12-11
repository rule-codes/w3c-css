public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.TextEmphasis {
    @frozen public struct Configuration: Sendable, Hashable, CustomStringConvertible {

        public let style: W3C.CSS.TextEmphasisStyle

        public let color: W3C.CSS.TextEmphasisColor?

        public init(style: W3C.CSS.TextEmphasisStyle, color: W3C.CSS.TextEmphasisColor? = nil) {
            self.style = style
            self.color = color
        }
    }
}
