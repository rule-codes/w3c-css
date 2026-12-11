public import W3C
public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum AbsoluteSize: String, Sendable, Hashable {

        case xxSmall = "xx-small"

        case xSmall = "x-small"

        case small = "small"

        case medium = "medium"

        case large = "large"

        case xLarge = "x-large"

        case xxLarge = "xx-large"

        case xxxLarge = "xxx-large"
    }
}

extension W3C.CSS.AbsoluteSize: CustomStringConvertible {

    public var description: String {
        return rawValue
    }
}
