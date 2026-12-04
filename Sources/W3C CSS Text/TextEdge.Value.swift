public import W3C
public import W3C_CSS_Shared

extension W3C.CSS.TextEdge {
    public enum Value: String, Sendable, Hashable, CaseIterable {

        case text

        case ideographic

        case ideographicInk = "ideographic-ink"
    }
}
