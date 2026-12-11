public import W3C_CSS

extension W3C.CSS.Namespace {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum URI: Hashable, Sendable {

        case url(String)
    }
}

extension W3C.CSS.Namespace.URI {

    var value: String {
        switch self {
        case .url(let url): url
        }
    }
}
