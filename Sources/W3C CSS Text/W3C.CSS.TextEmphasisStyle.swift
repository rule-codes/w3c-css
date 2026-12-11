public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum TextEmphasisStyle: Property {

        case none

        case shape(EmphasisShape, EmphasisFill)

        case string(W3C.CSSOM.String)

        case global(Global)
    }
}

extension W3C.CSS.TextEmphasisStyle {
    public static let property: String = "text-emphasis-style"
    public var description: String {
        switch self {
        case .none:
            return "none"

        case .shape(let emphasisShape, let emphasisFill):
            return "\(emphasisFill.rawValue) \(emphasisShape.rawValue)"

        case .string(let string):
            return string.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.TextEmphasisStyle {

    public static var filledDot: W3C.CSS.TextEmphasisStyle {
        .shape(.dot, .filled)
    }

    public static var openDot: W3C.CSS.TextEmphasisStyle {
        .shape(.dot, .open)
    }

    public static var filledCircle: W3C.CSS.TextEmphasisStyle {
        .shape(.circle, .filled)
    }

    public static var openCircle: W3C.CSS.TextEmphasisStyle {
        .shape(.circle, .open)
    }

    public static var filledDoubleCircle: W3C.CSS.TextEmphasisStyle {
        .shape(.doubleCircle, .filled)
    }

    public static var openDoubleCircle: W3C.CSS.TextEmphasisStyle {
        .shape(.doubleCircle, .open)
    }

    public static var filledTriangle: W3C.CSS.TextEmphasisStyle {
        .shape(.triangle, .filled)
    }

    public static var openTriangle: W3C.CSS.TextEmphasisStyle {
        .shape(.triangle, .open)
    }

    public static var filledSesame: W3C.CSS.TextEmphasisStyle {
        .shape(.sesame, .filled)
    }

    public static var openSesame: W3C.CSS.TextEmphasisStyle {
        .shape(.sesame, .open)
    }
}
