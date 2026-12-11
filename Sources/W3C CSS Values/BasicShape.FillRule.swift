public import W3C_CSS

extension W3C.CSS.BasicShape {
    @frozen public enum FillRule: String, Sendable, Hashable {

        case nonzero

        case evenodd
    }
}
