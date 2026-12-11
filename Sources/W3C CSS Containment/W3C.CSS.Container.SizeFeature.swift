public import W3C_CSS
import W3C_CSS_Syntax
import W3C_CSS_Values

extension W3C.CSS.Container {
    @frozen public enum SizeFeature: String, Sendable, Hashable {
        case width
        case height
        case inlineSize = "inline-size"
        case blockSize = "block-size"
    }
}
