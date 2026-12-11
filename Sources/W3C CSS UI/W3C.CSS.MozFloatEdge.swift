public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum MozFloatEdge: Property {

        case contentBox

        case marginBox

        case global(Global)
    }
}

extension W3C.CSS.MozFloatEdge {
    public static let property: String = "-moz-float-edge"

    public var description: String {
        switch self {
        case .contentBox:
            return "content-box"

        case .marginBox:
            return "margin-box"

        case .global(let global):
            return global.description
        }
    }
}
