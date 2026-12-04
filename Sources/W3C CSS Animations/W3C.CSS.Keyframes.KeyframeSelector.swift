public import W3C_CSS_Shared
public import W3C_CSS_Syntax
import W3C_CSS_Values

extension W3C.CSS.Keyframes {
    public enum KeyframeSelector: Sendable, Hashable {

        case from

        case to

        case percentage(Int)

        case timelineRange(String, Int)
    }
}
