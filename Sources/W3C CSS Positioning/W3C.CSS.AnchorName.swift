public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum AnchorName: Property {

        case none

        case single(W3C.CSSOM.DashedIdent)

        case multiple([W3C.CSSOM.DashedIdent])

        case global(Global)
    }
}

extension W3C.CSS.AnchorName {
    public static let property: String = "anchor-name"
}

extension W3C.CSS.AnchorName: CustomStringConvertible {

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .single(let ident):
            return ident.description

        case .multiple(let idents):
            return W3C.CSS.Serialization.joined(idents, separator: ", ")

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.AnchorName {

    public static func custom(_ name: String) -> Self {
        return .single(W3C.CSSOM.DashedIdent(name))
    }

    public static func customs(_ names: [String]) -> Self {
        return .multiple(names.map { W3C.CSSOM.DashedIdent($0) })
    }
}

extension W3C.CSS.AnchorName: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self = .single(.init(value))
    }
}
