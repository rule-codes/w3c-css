public import W3C_CSS

extension W3C.CSS.Marker {
    @frozen public enum Value: Sendable, Hashable, CustomStringConvertible {

        case none

        case url(W3C.CSSOM.Url)
    }
}
