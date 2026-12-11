public import W3C_CSS
public import W3C_CSS_Images
import W3C_CSS_Values

extension W3C.CSS.WebkitBoxReflect {
    @frozen public enum ReflectionMask: Sendable, Hashable {

        case gradient(W3C.CSS.Gradient)

        case url(W3C.CSSOM.Url)
    }
}
