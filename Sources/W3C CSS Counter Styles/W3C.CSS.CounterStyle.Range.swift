public import W3C_CSS_Shared
public import W3C_CSS_Syntax

extension W3C.CSS.CounterStyle {
    public enum Range: CustomStringConvertible, Hashable, Sendable {

        case specific(min: Int, max: Int)

        case auto

        case infinite
    }
}
