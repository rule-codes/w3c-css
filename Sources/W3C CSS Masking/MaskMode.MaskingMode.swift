public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.MaskMode {
    @frozen public enum MaskingMode: String, Sendable, Hashable {

        case alpha

        case luminance

        case matchSource = "match-source"
    }
}
