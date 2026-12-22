public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum TimelineScope: Property {

        case none

        case all

        case custom(W3C.CSSOM.DashedIdent)

        case multiple([W3C.CSSOM.DashedIdent])

        case global(Global)
    }
}

extension W3C.CSS.TimelineScope {
    public static let property: String = "timeline-scope"
}

extension W3C.CSS.TimelineScope: CustomStringConvertible {

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .all:
            return "all"

        case .custom(let ident):
            return ident.description

        case .multiple(let idents):
            return W3C.CSS.Serialization.joined(idents, separator: ", ")

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.TimelineScope {

    public static func custom(_ name: String) -> Self {
        return .custom(W3C.CSSOM.DashedIdent(name))
    }

    public static func multiple(_ names: [String]) -> Self {
        return .multiple(names.map { W3C.CSSOM.DashedIdent($0) })
    }
}
