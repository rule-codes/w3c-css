public import W3C_CSS

extension W3C.CSS {
    @frozen public struct TypeSelector: Sendable, Hashable {

        public let element: W3C.CSSOM.Ident

        public let namespace: W3C.CSS.Selector.Namespace?

        public init(_ element: W3C.CSSOM.Ident, namespace: W3C.CSS.Selector.Namespace? = nil) {
            self.element = element
            self.namespace = namespace
        }

        public init(_ element: String, namespace: W3C.CSS.Selector.Namespace? = nil) {
            self.element = W3C.CSSOM.Ident(element)
            self.namespace = namespace
        }
    }
}

extension W3C.CSS.TypeSelector: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(W3C.CSSOM.Ident(value))
    }
}

extension W3C.CSS.TypeSelector: CustomStringConvertible {

    public var description: String {
        return (namespace?.description ?? "") + element.description
    }
}
