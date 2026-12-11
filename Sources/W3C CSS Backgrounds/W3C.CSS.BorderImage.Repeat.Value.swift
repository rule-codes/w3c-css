public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.BorderImage.Repeat {
    @frozen public enum Value: Sendable, Hashable {

        case stretch

        case `repeat`

        case round

        case space
    }
}
