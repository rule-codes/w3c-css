public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.BorderImage {
    @frozen public enum Source: Sendable, Hashable {

        case none

        case url(W3C.CSSOM.Url)

        case linearGradient([String], String?)

        case radialGradient([String], String?)

        case repeatingLinearGradient([String], String?)

        case repeatingRadialGradient([String], String?)
    }
}
