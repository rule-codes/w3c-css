public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum ViewTimelineName: Property {

        case none

        case custom(W3C.CSSOM.DashedIdent)

        case global(Global)
    }
}

extension W3C.CSS.ViewTimelineName {
    public static let property: String = "view-timeline-name"
}

extension W3C.CSS.ViewTimelineName: CustomStringConvertible {

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .custom(let ident):
            return ident.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.ViewTimelineName {

    public static func custom(_ name: String) -> Self {
        return .custom(W3C.CSSOM.DashedIdent(name))
    }
}
