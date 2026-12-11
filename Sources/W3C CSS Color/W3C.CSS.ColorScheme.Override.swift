public import W3C_CSS

extension W3C.CSS.ColorScheme {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Override: Sendable, Hashable {

        case allowed

        case forbidden
    }
}
