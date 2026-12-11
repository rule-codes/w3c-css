public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum GridColumnValue: Sendable, Hashable, CustomStringConvertible {

        case auto

        case line(Int)

        case lineEnd(Int)

        case name(String)

        case span(Int)

        case spanTo(String)
    }
}
