public import W3C
public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum GenericFamily: String, Sendable, Hashable {

        case serif

        case sansSerif = "sans-serif"

        case monospace

        case cursive

        case fantasy

        case systemUi = "system-ui"

        case appleSystem = "-apple-system"

        case uiSerif = "ui-serif"

        case uiSansSerif = "ui-sans-serif"

        case uiMonospace = "ui-monospace"

        case uiRounded = "ui-rounded"

        case math

        case emoji

        case fangsong
    }
}

extension W3C.CSS.GenericFamily: CustomStringConvertible {

    public var description: String {
        return rawValue
    }
}
