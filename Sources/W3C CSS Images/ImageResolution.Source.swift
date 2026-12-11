public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS.ImageResolution {
    @frozen public enum Source: Sendable, Hashable {

        case fromImage

        case resolution(W3C.CSS.Resolution)

        case fromImageWithFallback(W3C.CSS.Resolution)
    }
}
