public import W3C_CSS_Shared

extension W3C.CSS.Namespace {
    public enum NamespaceURI: Hashable, Sendable {

        case url(String)
    }
}

extension W3C.CSS.Namespace.NamespaceURI {

    var value: String {
        switch self {
        case .url(let url): url
        }
    }
}
