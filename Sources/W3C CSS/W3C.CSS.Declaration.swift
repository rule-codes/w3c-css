extension W3C.CSS {
    @frozen public struct Declaration: Sendable, Hashable {

        public let name: Name

        public let value: String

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
    public var description: String {
        let importance = isImportant ? "!important" : ""
        var text = ""
        text.reserveCapacity(name.text.utf8.count + 1 + value.utf8.count + importance.utf8.count)
        text.append(name.text)
        text.append(":")
        text.append(value)
        text.append(importance)
        return text
    }
}
