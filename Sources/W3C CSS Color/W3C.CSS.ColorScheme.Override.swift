public import W3C_CSS

extension W3C.CSS.ColorScheme {
    @frozen public enum Override: Sendable, Hashable {

        case allowed

        case forbidden
    }
}
