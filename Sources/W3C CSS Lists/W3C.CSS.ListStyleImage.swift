public import W3C_CSS
public import W3C_CSS_Images
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum ListStyleImage: Property {

        case none

        case image(Image)

        case global(Global)
    }
}

extension W3C.CSS.ListStyleImage {
    public static let property: String = "list-style-image"

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .image(let image):
            return image.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.ListStyleImage {

    public static func url(_ url: W3C.CSSOM.Url) -> W3C.CSS.ListStyleImage {
        return .image(.url(url))
    }

    public static func linearGradient(_ stops: [W3C.CSS.Color]) -> W3C.CSS.ListStyleImage {
        return .image(.linearGradient(stops))
    }
}
