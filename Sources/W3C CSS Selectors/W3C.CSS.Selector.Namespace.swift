public import W3C_CSS

extension W3C.CSS.Selector {
    @frozen public enum Namespace: Sendable, Hashable {
        case any
        case absent
        case prefix(String)
    }
}

extension W3C.CSS.Selector.Namespace: CustomStringConvertible {
    public var description: String {
        switch self {
        case .any: "*|"
        case .absent: "|"
        case .prefix(let prefix): W3C.CSSOM.Ident(prefix).description + "|"
        }
    }
}
