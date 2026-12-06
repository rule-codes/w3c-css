extension W3C.CSS.Declaration {
    /// The name of a property, where a value names one: `transition-property`, `will-change`
    /// (CSS Transitions Level 1, section 2.1). It is made from the property's own type or from a
    /// custom property, so a use refers to a declaration.
    public struct Name: Sendable, Hashable {
        /// The name as it is written.
        public let text: String

        /// The name of the property type `Named`.
        public init<Named: W3C.CSS.Property>(_ property: Named.Type) {
            self.text = Named.property
        }

        /// The name of a custom property.
        public init(_ name: W3C.CSSOM.DashedIdent) {
            self.text = name.description
        }

        /// A property this package has no type for, by its identifier.
        public init(_ identifier: W3C.CSSOM.Ident) {
            self.text = identifier.description
        }
    }
}

extension W3C.CSS.Declaration.Name {
    /// A name read at run time: a custom property where the text starts with two dashes, else an identifier.
    public init(_ text: String) {
        if text.hasPrefix("--") {
            self.init(W3C.CSSOM.DashedIdent(text))
        } else {
            self.init(W3C.CSSOM.Ident(text))
        }
    }
}

extension W3C.CSS.Declaration.Name: CustomStringConvertible {
    public var description: String { text }
}

extension W3C.CSS.Declaration.Name: Binary.Serializable {
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ name: borrowing Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        W3C.CSS.Serialization.append(name.text, into: &buffer)
    }
}

extension W3C.CSS.Declaration.Name: ExpressibleByStringLiteral {
    /// A property by its identifier, or a custom property where the text starts with two dashes.
    public init(stringLiteral value: String) {
        self.init(value)
    }
}
