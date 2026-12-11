public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS.BorderBottom {
    @frozen public struct Properties: Sendable, Hashable, CustomStringConvertible {

        public let width: W3C.CSS.BorderWidth?

        public let style: W3C.CSS.LineStyle?

        public let color: W3C.CSS.Color?

        public init(width: W3C.CSS.BorderWidth? = nil, style: W3C.CSS.LineStyle? = nil, color: W3C.CSS.Color? = nil) {
            self.width = width
            self.style = style
            self.color = color
        }
    }
}
