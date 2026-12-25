extension W3C.CSS {
    @frozen public struct Substitution: Sendable, Hashable {
        public let name: W3C.CSSOM.DashedIdent

        public let fallback: String?

        public init(_ name: W3C.CSSOM.DashedIdent, fallback: String? = nil) {
            self.name = name
            self.fallback = fallback
        }
    }
}

extension W3C.CSS.Substitution: Binary.Serializable {
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ substitution: borrowing Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        W3C.CSS.Serialization.append("var(", into: &buffer)
        W3C.CSS.Serialization.append(substitution.name.description, into: &buffer)
        if let fallback = substitution.fallback {
            W3C.CSS.Serialization.append(", ", into: &buffer)
            W3C.CSS.Serialization.append(fallback, into: &buffer)
        }
        W3C.CSS.Serialization.append(")", into: &buffer)
    }
}

extension W3C.CSS.Substitution: CustomStringConvertible {
    public var description: String {
        var text = "var("
        text += name.description
        if let fallback {
            text += ", "
            text += fallback
        }
        text += ")"
        return text
    }
}

extension W3C.CSS.Substitution: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(W3C.CSSOM.DashedIdent(value))
    }
}
