public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct Highlight: PseudoElement {

        public let identifier: String?

        public init(_ identifier: String? = nil) {
            self.identifier = identifier
        }
    }
}

extension W3C.CSS.Highlight {
    @inlinable public static var name: String { "highlight" }
}

extension W3C.CSS.Highlight: CustomStringConvertible {

    public var description: String {
        guard let identifier else {
            return Self.prefix + Self.name
        }
        return Self.prefix + "highlight(\(identifier))"
    }
}
