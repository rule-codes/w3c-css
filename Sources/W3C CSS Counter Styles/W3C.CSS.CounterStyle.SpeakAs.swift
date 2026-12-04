public import W3C_CSS_Shared
public import W3C_CSS_Syntax

extension W3C.CSS.CounterStyle {
    public enum SpeakAs: String, Hashable, Sendable {

        case numbers

        case words

        case counters

        case countersStyle = "counters style"

        case none

        case auto
    }
}
