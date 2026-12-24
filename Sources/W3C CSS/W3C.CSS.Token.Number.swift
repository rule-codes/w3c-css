extension W3C.CSS.Token {
    @frozen public struct Number: Sendable, Hashable {
        public var representation: String

        public init(_ representation: String) {
            self.representation = representation
        }
    }
}

extension W3C.CSS.Token.Number {
    public var isInteger: Bool {
        !representation.utf8.contains { $0 == UInt8(ascii: ".") || $0 == UInt8(ascii: "e") || $0 == UInt8(ascii: "E") }
    }

    public var isSigned: Bool {
        representation.hasPrefix("+") || representation.hasPrefix("-")
    }
}
