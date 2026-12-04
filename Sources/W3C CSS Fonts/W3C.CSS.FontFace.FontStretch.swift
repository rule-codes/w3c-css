public import W3C_CSS_Shared
public import W3C_CSS_Syntax
public import W3C_CSS_Values

extension W3C.CSS.FontFace {
    public enum FontStretch: CustomStringConvertible, Hashable, Sendable {

        case value(Int)

        case range(Int, Int)

        case normal

        case ultraCondensed

        case extraCondensed

        case condensed

        case semiCondensed

        case semiExpanded

        case expanded

        case extraExpanded

        case ultraExpanded
    }
}
