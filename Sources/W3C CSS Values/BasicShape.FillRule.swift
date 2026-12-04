public import W3C_CSS_Shared

extension W3C.CSS.BasicShape {
    public enum FillRule: String, Sendable, Hashable {

        case nonzero

        case evenodd
    }
}
