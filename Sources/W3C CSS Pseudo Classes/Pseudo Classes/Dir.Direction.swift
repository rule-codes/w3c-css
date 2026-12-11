public import W3C
public import W3C_CSS

extension W3C.CSS.Dir {
    @frozen public enum Direction: String, Sendable, Hashable {

        case ltr

        case rtl
    }
}
