public import W3C_CSS

extension W3C.CSS.FontSizeAdjust {
    @frozen public enum ValueOrFromFont: Sendable, Hashable, CustomStringConvertible {

        case value(Double)

        case fromFont
    }
}
