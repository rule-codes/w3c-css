public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.BorderImage {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Source: Sendable, Hashable {

        case none

        case url(W3C.CSSOM.Url)

        case linearGradient([String], String?)

        case radialGradient([String], String?)

        case repeatingLinearGradient([String], String?)

        case repeatingRadialGradient([String], String?)
    }
}
