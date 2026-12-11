public import W3C_CSS
public import W3C_CSS_Images
import W3C_CSS_Positioning
import W3C_CSS_Values

extension W3C.CSS.Mask {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Reference: Sendable, Hashable, CustomStringConvertible {

        case none

        case url(W3C.CSSOM.Url)

        case image(W3C.CSS.Image)
    }
}

extension W3C.CSS.Mask.Reference {

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .url(let url):
            return url.description

        case .image(let image):
            return image.description
        }
    }
}
