public import W3C_CSS
import W3C_CSS_Selectors
import W3C_CSS_Syntax

extension W3C.CSS.Supports {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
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
