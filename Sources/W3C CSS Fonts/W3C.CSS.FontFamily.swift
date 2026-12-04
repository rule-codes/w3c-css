public import W3C_CSS_Shared
import W3C_CSS_Variables

extension W3C.CSS {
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
        var families = specificNames.map { Family.specific($0) }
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
            return families.map { $0.description }.joined(separator: ", ")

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

            // WHY: A name that is not one plain identifier is written as a string, escaped.
            let plain = W3C.CSSOM.Ident(name).description == name && !name.contains("-") && !name.contains(".")
            return plain ? name : W3C.CSSOM.String(name).description

        case .generic(let family):
            return family.description

        case .multiple(let families):
            return families.map { $0.description }.joined(separator: ", ")

        case .substitution(let substitution):
            return substitution.description
        }
    }
}
