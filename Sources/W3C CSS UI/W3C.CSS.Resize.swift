public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum Resize: Property {

        case none

        case both

        case horizontal

        case vertical

        case block

        case inline

        case global(Global)
    }
}

extension W3C.CSS.Resize {
    public static let property: String = "resize"

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .both:
            return "both"

        case .horizontal:
            return "horizontal"

        case .vertical:
            return "vertical"

        case .block:
            return "block"

        case .inline:
            return "inline"

        case .global(let global):
            return global.description
        }
    }
}
