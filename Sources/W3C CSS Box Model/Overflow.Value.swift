public import W3C_CSS

extension W3C.CSS.Overflow {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Value: String, Sendable, Hashable {

        case visible

        case hidden

        case clip

        case scroll

        case auto
    }
}
