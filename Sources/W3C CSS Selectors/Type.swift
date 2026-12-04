public import W3C_CSS_Shared

extension W3C.CSS {
    /// A type selector: the name of an element (Selectors Level 4, section 5.1).
    ///
    /// The name is an identifier of the document language, so this package holds it as one and names no
    /// document language's element types.
    public struct TypeSelector: Sendable, Hashable {

        public let element: W3C.CSSOM.Ident

        public init(_ element: W3C.CSSOM.Ident) {
            self.element = element
        }

        /// The element of this name, in the letter case given: the document language decides whether case matters.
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
