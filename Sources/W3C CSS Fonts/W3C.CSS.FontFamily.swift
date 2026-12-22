public import W3C_CSS
import W3C_CSS_Variables

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum FontFamily: Property {

        case families([Family])

        case family(Family)

        case global(Global)
    }
}

extension W3C.CSS.FontFamily {
    public static let property: String = "font-family"

    public static func specific(_ names: String...) -> W3C.CSS.FontFamily {
        .families(names.map { Family.specific($0) })
    }

    public static func generic(_ family: W3C.CSS.GenericFamily) -> W3C.CSS.FontFamily {
        .family(.generic(family))
    }

    public static func withFallback(
        _ specificNames: [String],
        fallback: W3C.CSS.GenericFamily
    ) -> W3C.CSS.FontFamily {
        var families: [Family] = []
        families.reserveCapacity(specificNames.count + 1)
        for name in specificNames { families.append(.specific(name)) }
        families.append(.generic(fallback))
        return .families(families)
    }

    public static let serif: W3C.CSS.FontFamily = .generic(.serif)
    public static let sansSerif: W3C.CSS.FontFamily = .generic(.sansSerif)
    public static let monospace: W3C.CSS.FontFamily = .generic(.monospace)
    public static let cursive: W3C.CSS.FontFamily = .generic(.cursive)
    public static let fantasy: W3C.CSS.FontFamily = .generic(.fantasy)
    public static let systemUi: W3C.CSS.FontFamily = .generic(.systemUi)

    public var description: String {
        switch self {
        case .families(let families):
            return W3C.CSS.Serialization.joined(families, separator: ", ")

        case .family(let family):
            return family.description

        case .global(let value):
            return value.description
        }
    }
}

extension W3C.CSS.FontFamily {
}

extension W3C.CSS.FontFamily.Family {

    public var description: String {
        switch self {
        case .specific(let name):

            let plain = W3C.CSSOM.Ident(name).description == name && !name.contains("-") && !name.contains(".")
            return plain ? name : W3C.CSSOM.String(name).description

        case .generic(let family):
            return family.description

        case .multiple(let families):
            return W3C.CSS.Serialization.joined(families, separator: ", ")

        case .substitution(let substitution):
            return substitution.description
        }
    }
}
