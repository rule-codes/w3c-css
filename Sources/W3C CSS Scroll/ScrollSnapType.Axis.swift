public import W3C_CSS_Shared
import W3C_CSS_Values

extension W3C.CSS.ScrollSnapType {
    public enum Axis: String, Sendable {

        case x

        case y

        case block

        case inline

        case both
    }
}
