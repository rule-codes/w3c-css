public import W3C_CSS

extension W3C.CSS {
    @frozen public struct TypeSelector: Sendable, Hashable {

        public let element: W3C.CSSOM.Ident

        public init(_ element: W3C.CSSOM.Ident) {
            self.element = element
        }

        public init(_ element: String) {
            self.element = W3C.CSSOM.Ident(element)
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
        return element.description
    }
}
