public import W3C_CSS_Shared
public import W3C_CSS_Syntax
public import W3C_CSS_Values

extension W3C.CSS.Container {
    public enum SizeFeature: String, Sendable, Hashable {
        case width
        case height
        case inlineSize = "inline-size"
        case blockSize = "block-size"
    }
}
