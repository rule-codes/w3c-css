public import W3C_CSS_Shared
public import W3C_CSS_Syntax
public import W3C_CSS_Values

extension W3C.CSS.Page {
    public enum PageOrientation: String, Hashable, Sendable {
        case portrait
        case landscape
    }
}
