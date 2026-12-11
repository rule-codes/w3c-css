public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct Part: PseudoElement {

        public let partName: String?

        public init(_ partName: String? = nil) {
            self.partName = partName
        }
    }
}

extension W3C.CSS.Part {
    @inlinable public static var name: String { "part" }
}

extension W3C.CSS.Part: CustomStringConvertible {

    public var description: String {
        guard let partName else {
            return Self.prefix + Self.name
        }
        return Self.prefix + "part(\(partName))"
    }
}
