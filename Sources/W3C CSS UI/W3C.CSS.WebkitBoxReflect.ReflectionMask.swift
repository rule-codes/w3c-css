public import W3C_CSS_Images
public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS.WebkitBoxReflect {
    public enum ReflectionMask: Sendable, Hashable {

        case gradient(W3C.CSS.Gradient)

        case url(W3C.CSSOM.Url)
    }
}
