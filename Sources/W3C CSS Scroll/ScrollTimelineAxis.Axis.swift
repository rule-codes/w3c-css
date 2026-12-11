public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.ScrollTimelineAxis {
    @frozen public enum Axis: String, Sendable {

        case block

        case inline

        case y

        case x
    }
}
