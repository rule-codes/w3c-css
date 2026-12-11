public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum TimelineRangeName: String, Sendable, Hashable, CaseIterable {

        case cover

        case contain

        case entry

        case exit

        case entryCrossing = "entry-crossing"

        case exitCrossing = "exit-crossing"
    }
}
