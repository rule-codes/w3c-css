public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.PositionVisibility {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Condition: String, Sendable, Hashable {

        case anchorsVisible = "anchors-visible"

        case noOverflow = "no-overflow"
    }
}
