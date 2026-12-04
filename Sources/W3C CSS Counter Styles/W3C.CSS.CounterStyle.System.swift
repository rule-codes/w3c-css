public import W3C_CSS_Shared
public import W3C_CSS_Syntax

extension W3C.CSS.CounterStyle {
    public enum System: String, Hashable, Sendable {

        case cyclic

        case numeric

        case alphabetic

        case symbolic

        case additive

        case fixed

        case extends
    }
}
