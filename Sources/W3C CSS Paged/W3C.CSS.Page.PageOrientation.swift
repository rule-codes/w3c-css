public import W3C_CSS

extension W3C.CSS.Page {
    @frozen public enum PageOrientation: String, Hashable, Sendable {
        case upright
        case rotateLeft = "rotate-left"
        case rotateRight = "rotate-right"
    }
}
