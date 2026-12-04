public import W3C_CSS_Shared

extension W3C.CSS.PaintOrder {
    public enum PaintLayer: String, Sendable, Hashable, CaseIterable {

        case fill

        case stroke

        case markers
    }
}
