public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.ScrollSnapType {
    public enum Strictness: String, Sendable {

        case mandatory

        case proximity
    }
}
