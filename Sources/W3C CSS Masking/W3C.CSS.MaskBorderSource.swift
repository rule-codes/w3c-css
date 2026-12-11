public import W3C_CSS
public import W3C_CSS_Images
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum MaskBorderSource: Property {

        case none

        case url(W3C.CSSOM.Url)

        case gradient(Gradient)

        case global(Global)
    }
}

extension W3C.CSS.MaskBorderSource {
    public static let property: String = "mask-border-source"

    public static let `default` = W3C.CSS.MaskBorderSource.none
}

extension W3C.CSS.MaskBorderSource: CustomStringConvertible {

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
