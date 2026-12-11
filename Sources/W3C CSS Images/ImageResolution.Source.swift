public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS.ImageResolution {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Source: Sendable, Hashable {

        case fromImage

        case resolution(W3C.CSS.Resolution)

        case fromImageWithFallback(W3C.CSS.Resolution)
    }
}
