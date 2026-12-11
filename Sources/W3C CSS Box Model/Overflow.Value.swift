public import W3C_CSS

extension W3C.CSS.Overflow {
    @frozen public enum Value: String, Sendable, Hashable {

        case visible

        case hidden

        case clip

        case scroll

        case auto
    }
}
