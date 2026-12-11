public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum TextEmphasisPosition: Property {

        case auto

        case position(HorizontalEmphasisPosition, VerticalEmphasisPosition?)

        case global(Global)
    }
}

extension W3C.CSS.TextEmphasisPosition {
    public static let property: String = "text-emphasis-position"
    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .position(let horizontal, let vertical):
            if let vertical {
                return "\(horizontal.rawValue) \(vertical.rawValue)"
            }
            return horizontal.rawValue

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.TextEmphasisPosition {

    public static var overRight: W3C.CSS.TextEmphasisPosition {
        .position(.over, .right)
    }

    public static var overLeft: W3C.CSS.TextEmphasisPosition {
        .position(.over, .left)
    }

    public static var underRight: W3C.CSS.TextEmphasisPosition {
        .position(.under, .right)
    }

    public static var underLeft: W3C.CSS.TextEmphasisPosition {
        .position(.under, .left)
    }

    public static var over: W3C.CSS.TextEmphasisPosition {
        .position(.over, nil)
    }

    public static var under: W3C.CSS.TextEmphasisPosition {
        .position(.under, nil)
    }
}
