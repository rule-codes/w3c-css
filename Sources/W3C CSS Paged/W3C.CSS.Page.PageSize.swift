public import W3C_CSS_Shared
public import W3C_CSS_Syntax
public import W3C_CSS_Values

extension W3C.CSS.Page {
    public enum PageSize: Hashable, Sendable {

        case a3
        case a4
        case a5
        case b4
        case b5

        case letter
        case legal
        case ledger

        case auto

        case custom(width: W3C.CSS.LengthPercentage, height: W3C.CSS.LengthPercentage)
    }
}
