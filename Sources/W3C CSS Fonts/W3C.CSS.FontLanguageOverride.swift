public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum FontLanguageOverride: Property {

        case normal

        case language(W3C.CSSOM.String)

        case global(Global)
    }
}

extension W3C.CSS.FontLanguageOverride {
    public static let property: String = "font-language-override"

    public var description: String {
        switch self {
        case .normal:
            return "normal"

        case .language(let langTag):
            return langTag.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.FontLanguageOverride {

    public static var english: W3C.CSS.FontLanguageOverride {
        .language(.init("ENG"))
    }

    public static var turkish: W3C.CSS.FontLanguageOverride {
        .language(.init("TRK"))
    }

    public static var korean: W3C.CSS.FontLanguageOverride {
        .language(.init("KOR"))
    }

    public static var danish: W3C.CSS.FontLanguageOverride {
        .language(.init("DAN"))
    }

    public static var japanese: W3C.CSS.FontLanguageOverride {
        .language(.init("JAN"))
    }
}
