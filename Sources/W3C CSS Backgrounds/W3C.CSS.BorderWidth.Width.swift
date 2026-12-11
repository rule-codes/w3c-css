public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS.BorderWidth {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Width: Sendable, Hashable, CustomStringConvertible, W3C.CSS.LengthConvertible {

        case thin

        case medium

        case thick

        case length(W3C.CSS.Length)
    }
}

extension W3C.CSS.BorderWidth.Width {

    public var description: String {
        switch self {
        case .thin:
            return "thin"

        case .medium:
            return "medium"

        case .thick:
            return "thick"

        case .length(let length):
            return length.description
        }
    }
}
