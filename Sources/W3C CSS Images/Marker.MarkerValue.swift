public import W3C_CSS_Shared

extension W3C.CSS.Marker {
    public enum MarkerValue: Sendable, Hashable, CustomStringConvertible {

        case none

        case url(W3C.CSSOM.Url)
    }
}
