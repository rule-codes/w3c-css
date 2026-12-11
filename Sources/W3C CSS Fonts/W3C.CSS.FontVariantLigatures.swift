public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum FontVariantLigatures: Property {

        case normal

        case none

        case options([LigatureOption])

        case global(Global)

        public init(_ options: [LigatureOption]) {
            self =
                if options.isEmpty {
                    .normal
                } else {
                    .options(options)
                }
        }

        public init(_ options: LigatureOption...) {
            self.init(options)
        }
    }
}

extension W3C.CSS.FontVariantLigatures {
    public static let property: String = "font-variant-ligatures"
}

extension W3C.CSS.FontVariantLigatures: CustomStringConvertible {

    public var description: String {
        switch self {
        case .normal:
            return "normal"

        case .none:
            return "none"

        case .options(let options):
            return W3C.CSS.Serialization.joined(options, separator: " ") { ligatureOption in ligatureOption.rawValue }

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.FontVariantLigatures {

    public static var all: W3C.CSS.FontVariantLigatures {
        .options([.commonLigatures, .discretionaryLigatures, .historicalLigatures, .contextual])
    }

    public static var disableAll: W3C.CSS.FontVariantLigatures {
        .options([
            .noCommonLigatures, .noDiscretionaryLigatures, .noHistoricalLigatures, .noContextual,
        ])
    }

    public static var standard: W3C.CSS.FontVariantLigatures {
        .options([.commonLigatures, .contextual])
    }

    public static var historical: W3C.CSS.FontVariantLigatures {
        .options([.commonLigatures, .discretionaryLigatures, .historicalLigatures, .contextual])
    }
}
