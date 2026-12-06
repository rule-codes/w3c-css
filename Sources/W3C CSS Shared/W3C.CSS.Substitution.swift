extension W3C.CSS {
    /// The `var()` function: a custom property in place of a value, with the text to use where the
    /// property is not set (CSS Custom Properties for Cascading Variables Level 1, section 3).
    ///
    /// It is the one model of a reference in this package. Every property accepts one in place of
    /// its whole value, through `Global`; a value type that can be part of a larger value holds one itself.
    public struct Substitution: Sendable, Hashable {
        public let name: W3C.CSSOM.DashedIdent

        /// The fallback as it is written after the comma.
        public let fallback: String?

        public init(_ name: W3C.CSSOM.DashedIdent, fallback: String? = nil) {
            self.name = name
            self.fallback = fallback
        }
    }
}

extension W3C.CSS.Substitution: Binary.Serializable {
    /// The name is escaped by `W3C.CSSOM.DashedIdent.description`, which builds a new string (rule-codes/w3c-cssom#1).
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
    public var description: String { String(self) }
}

extension W3C.CSS.Substitution: ExpressibleByStringLiteral {
    /// A reference to the custom property of this name, with or without its two leading dashes.
    public init(stringLiteral value: String) {
        self.init(W3C.CSSOM.DashedIdent(value))
    }
}
