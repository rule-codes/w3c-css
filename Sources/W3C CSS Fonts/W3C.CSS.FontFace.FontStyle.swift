public import W3C_CSS_Shared
public import W3C_CSS_Syntax
public import W3C_CSS_Values

extension W3C.CSS.FontFace {
    public enum FontStyle: CustomStringConvertible, Hashable, Sendable {

        case normal

        case italic

        case oblique(Int? = nil)

        case obliqueRange(Int, Int)
    }
}
