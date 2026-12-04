public import W3C_CSS_Shared

extension W3C.CSS {
    /// The `@namespace` rule (CSS Namespaces Level 3, section 2): an optional prefix and a namespace name.
    public struct Namespace: AtRule, CustomStringConvertible {
        public var prefix: String?

        // swift-linter:disable:next raw concept
        // REASON: A CSS namespace name, compared as text and never fetched; CSSOM writes it as a url(). RFC_3986.URI would bring swift-rfc-3986 into all of CSS.
        public var uri: String

        public init(prefix: String? = nil, uri: String) {
            self.prefix = prefix
            self.uri = uri
        }
    }
}

extension W3C.CSS.Namespace {
    public static let identifier: String = "namespace"

    /// The prefix as an identifier, then the namespace name as a url (CSSOM, section 6.4.6).
    public var prelude: String {
        (prefix.map { W3C.CSSOM.Ident($0).description + " " } ?? "") + W3C.CSSOM.Url(uri).description
    }

    public var rule: W3C.CSS.Rule { .at(.init(Self.identifier, prelude)) }

    public var description: String { rule.description }

    public static func `default`(_ uri: NamespaceURI) -> W3C.CSS.Namespace {
        W3C.CSS.Namespace(uri: uri.value)
    }

    // swift-linter:disable:next raw concept
    // REASON: A CSS namespace name, compared as text and never fetched; see `uri`.
    public static func `default`(_ uri: String) -> W3C.CSS.Namespace {
        W3C.CSS.Namespace(uri: uri)
    }

    public static func prefixed(_ prefix: String, _ uri: NamespaceURI) -> W3C.CSS.Namespace {
        W3C.CSS.Namespace(prefix: prefix, uri: uri.value)
    }

    // swift-linter:disable:next raw concept
    // REASON: A CSS namespace name, compared as text and never fetched; see `uri`.
    public static func prefixed(_ prefix: String, _ uri: String) -> W3C.CSS.Namespace {
        W3C.CSS.Namespace(prefix: prefix, uri: uri)
    }
}

extension W3C.CSS.Namespace {

    public enum NamespaceURI: Hashable, Sendable {

        case url(String)
    }

    public struct CommonNamespaces {
    }
}

extension W3C.CSS.Namespace.NamespaceURI {

    var value: String {
        switch self {
        case .url(let url): url
        }
    }
}

extension W3C.CSS.Namespace.CommonNamespaces {

    public static let xhtml = "http://www.w3.org/1999/xhtml"

    public static let svg = "http://www.w3.org/2000/svg"

    public static let mathML = "http://www.w3.org/1998/Math/MathML"

    public static let xlink = "http://www.w3.org/1999/xlink"
}
