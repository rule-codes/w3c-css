public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum PositionAnchor: Property {

        case auto

        case anchorName(W3C.CSSOM.DashedIdent)

        case global(Global)
    }
}

extension W3C.CSS.PositionAnchor {
    public static let property: String = "position-anchor"

    public static func anchorName(_ name: String) -> W3C.CSS.PositionAnchor {
        .anchorName(W3C.CSSOM.DashedIdent(name))
    }

    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .anchorName(let name):
            return name.description

        case .global(let global):
            return global.description
        }
    }
}
