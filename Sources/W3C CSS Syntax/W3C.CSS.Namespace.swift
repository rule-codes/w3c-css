public import W3C_CSS

extension W3C.CSS {
    @frozen public struct Namespace: AtRule, CustomStringConvertible {
        public var prefix: String?

        public var uri: W3C.CSSOM.Url

        public init(prefix: String? = nil, uri: W3C.CSSOM.Url) {
            self.prefix = prefix
            self.uri = uri
        }
    }
}

extension W3C.CSS.Namespace {
    public static let identifier: String = "namespace"

    public var prelude: String {
        (prefix.map { W3C.CSSOM.Ident($0).description + " " } ?? "") + uri.description
    }

    public var rule: W3C.CSS.Rule { .at(.init(Self.identifier, prelude)) }

    public var description: String { rule.description }

    public static func `default`(_ uri: URI) -> W3C.CSS.Namespace {
        W3C.CSS.Namespace(uri: W3C.CSSOM.Url(uri.value))
    }

    public static func `default`(_ uri: W3C.CSSOM.Url) -> W3C.CSS.Namespace {
        W3C.CSS.Namespace(uri: uri)
    }

    public static func prefixed(_ prefix: String, _ uri: URI) -> W3C.CSS.Namespace {
        W3C.CSS.Namespace(prefix: prefix, uri: W3C.CSSOM.Url(uri.value))
    }

    public static func prefixed(_ prefix: String, _ uri: W3C.CSSOM.Url) -> W3C.CSS.Namespace {
        W3C.CSS.Namespace(prefix: prefix, uri: uri)
    }
}
