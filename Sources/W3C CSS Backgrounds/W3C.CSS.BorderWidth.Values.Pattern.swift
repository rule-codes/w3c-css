public import W3C_CSS

extension W3C.CSS.BorderWidth.Values {

    @usableFromInline enum Pattern: Sendable, Hashable {
        case all
        case verticalHorizontal
        case topHorizontalBottom
        case fourSides
    }
}
