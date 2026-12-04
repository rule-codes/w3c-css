public import W3C_CSS_Shared
public import W3C_CSS_Syntax
public import W3C_CSS_Values

extension W3C.CSS.FontFace {
    public enum Source: CustomStringConvertible {

        case local(String)

        case url(String, format: String? = nil, tech: String? = nil)
    }
}
