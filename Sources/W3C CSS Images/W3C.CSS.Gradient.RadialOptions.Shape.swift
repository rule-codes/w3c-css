public import W3C
public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.Gradient.RadialOptions {
    @frozen public enum Shape: String, Sendable, Hashable {

        case circle

        case ellipse
    }
}
