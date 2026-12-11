public import W3C_CSS

extension W3C.CSS.Marker {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Value: Sendable, Hashable, CustomStringConvertible {

        case none

        case url(W3C.CSSOM.Url)
    }
}
