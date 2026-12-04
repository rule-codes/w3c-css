public import W3C_CSS_Shared
public import W3C_CSS_Syntax
public import W3C_CSS_Values

extension W3C.CSS.PositionTry {
    public enum AnchorValue: Hashable, Sendable {

        case anchor(String)

        case calc(String)
    }
}
