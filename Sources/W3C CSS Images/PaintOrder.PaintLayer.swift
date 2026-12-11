public import W3C_CSS

extension W3C.CSS.PaintOrder {
    @frozen public enum PaintLayer: String, Sendable, Hashable, CaseIterable {

        case fill

        case stroke

        case markers
    }
}
