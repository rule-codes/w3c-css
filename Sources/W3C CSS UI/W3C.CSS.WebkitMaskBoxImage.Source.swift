public import W3C_CSS_Images
public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS.WebkitMaskBoxImage {
    public enum Source: Sendable, Hashable {

        case url(W3C.CSSOM.Url)

        case gradient(W3C.CSS.Gradient)
    }
}
