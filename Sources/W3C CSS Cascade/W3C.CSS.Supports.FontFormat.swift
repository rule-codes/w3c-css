public import W3C_CSS_Selectors
public import W3C_CSS_Shared
public import W3C_CSS_Syntax

extension W3C.CSS.Supports {
    public enum FontFormat: String, Hashable, Sendable {
        case collection = "collection"
        case embeddedOpenType = "embedded-opentype"
        case opentype = "opentype"
        case svg = "svg"
        case truetype = "truetype"
        case woff = "woff"
        case woff2 = "woff2"
    }
}
