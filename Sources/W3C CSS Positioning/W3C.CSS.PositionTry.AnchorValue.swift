public import W3C_CSS_Shared
import W3C_CSS_Syntax
import W3C_CSS_Values

extension W3C.CSS.PositionTry {
    public enum AnchorValue: Hashable, Sendable {

        case anchor(String)

        case calc(String)
    }
}
