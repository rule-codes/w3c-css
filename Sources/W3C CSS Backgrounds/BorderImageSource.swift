public import W3C_CSS_Images
public import W3C_CSS_Shared
import W3C_CSS_Values

public enum BorderImageSource: Property {

    case none

    case url(W3C.CSSOM.Url)

    case gradient(Gradient)

    case global(Global)
}

extension BorderImageSource {
    public static let property: String = "border-image-source"
}

extension BorderImageSource {

    public static let `default` = BorderImageSource.none
}

extension BorderImageSource: CustomStringConvertible {

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .url(let path):
            return path.description

        case .gradient(let gradient):

            return gradient.description

        case .global(let global):
            return global.description
        }
    }
}
