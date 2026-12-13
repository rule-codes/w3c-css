public import W3C_CSS

extension W3C.CSS.GridLine {

    @usableFromInline enum LineType: Sendable, Hashable {
        case number(Int)
        case name(String)
        case span(Int)
        case spanName(String)
        case auto
    }
}
