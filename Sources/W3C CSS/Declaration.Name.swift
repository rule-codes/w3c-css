extension W3C.CSS.Declaration {
    @frozen public struct Name: Sendable, Hashable {
        public let text: String

        public init<Named: W3C.CSS.Property>(_ property: Named.Type) {
            self.text = Named.property
        }

        public init(_ name: W3C.CSSOM.DashedIdent) {
            self.text = name.description
        }

        public init(_ identifier: W3C.CSSOM.Ident) {
            self.text = identifier.description
        }
    }
}

extension W3C.CSS.Declaration.Name {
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
    public init(stringLiteral value: String) {
        self.init(value)
    }
}
