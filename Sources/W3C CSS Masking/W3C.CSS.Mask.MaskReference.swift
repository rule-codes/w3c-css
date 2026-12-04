public import W3C_CSS_Images
public import W3C_CSS_Positioning
public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS.Mask {
    public enum MaskReference: Sendable, Hashable, CustomStringConvertible {

        case none

        case url(W3C.CSSOM.Url)

        /// Any image: a gradient, or an image held in a custom property.
        case image(W3C.CSS.Image)
    }
}

extension W3C.CSS.Mask.MaskReference {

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
