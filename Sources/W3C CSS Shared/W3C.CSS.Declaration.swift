extension W3C.CSS {
    /// One property set to one value (CSS Syntax Module Level 3, section 5.4.6).
    public struct Declaration: Sendable, Hashable {

        /// The property's name, a custom property's with its two dashes.
        public let name: Name

        public let value: String

        /// Whether the declaration carries `!important` (CSS Cascading Level 4, section 6.4).
        public let isImportant: Bool

        public init(name: Name, value: String, isImportant: Bool = false) {
            self.name = name
            self.value = value
            self.isImportant = isImportant
        }
    }
}

extension W3C.CSS.Declaration: Binary.Serializable {
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ declaration: borrowing Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        W3C.CSS.Serialization.append(declaration.name.text, into: &buffer)
        W3C.CSS.Serialization.append(":", into: &buffer)
        W3C.CSS.Serialization.append(declaration.value, into: &buffer)
        if declaration.isImportant { W3C.CSS.Serialization.append("!important", into: &buffer) }
    }
}

extension W3C.CSS.Declaration: CustomStringConvertible {
    /// Joins the stored parts into the one string; the text written through a buffer would add the buffer.
    public var description: String {
        name.text + ":" + value + (isImportant ? "!important" : "")
    }
}
