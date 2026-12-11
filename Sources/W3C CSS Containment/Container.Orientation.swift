public import W3C_CSS
import W3C_CSS_Syntax
import W3C_CSS_Values

extension W3C.CSS.Container {
    @frozen public enum Orientation: String, Hashable, Sendable {
        case portrait
        case landscape
    }
}
