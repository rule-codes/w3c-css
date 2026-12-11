public import W3C
public import W3C_CSS

extension W3C.CSS.TextEdge {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum OverValue: String, Sendable, Hashable, CaseIterable {

        case text

        case ideographic

        case ideographicInk = "ideographic-ink"

        case cap

        case ex
    }
}
