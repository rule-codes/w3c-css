public import W3C_CSS

extension W3C.CSS.Size {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Keyword: String, Sendable {

        case maxContent = "max-content"

        case minContent = "min-content"

        case fitContent = "fit-content"

        case containingBlock = "contain"

        case cover
    }
}
