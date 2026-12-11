public import W3C_CSS

extension W3C.CSS.Length {
    @frozen public enum Keyword: String, Sendable {

        case auto

        case maxContent = "max-content"

        case minContent = "min-content"

        case fitContent = "fit-content"
    }
}
