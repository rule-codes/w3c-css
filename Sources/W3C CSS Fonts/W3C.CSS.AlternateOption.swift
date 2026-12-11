public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum AlternateOption: Sendable, Hashable, CustomStringConvertible {

        case historicalForms

        case stylistic(String)

        case styleset(String)

        case characterVariant(String)

        case swash(String)

        case ornaments(String)

        case annotation(String)
    }
}
