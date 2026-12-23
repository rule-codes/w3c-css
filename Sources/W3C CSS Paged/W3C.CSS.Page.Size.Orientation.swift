public import W3C_CSS

extension W3C.CSS.Page.Size {
    @frozen public enum Orientation: String, Hashable, Sendable {
        case portrait
        case landscape
    }
}
