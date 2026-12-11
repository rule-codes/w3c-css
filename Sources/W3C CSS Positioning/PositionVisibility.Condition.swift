public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.PositionVisibility {
    @frozen public enum Condition: String, Sendable, Hashable {

        case anchorsVisible = "anchors-visible"

        case noOverflow = "no-overflow"
    }
}
