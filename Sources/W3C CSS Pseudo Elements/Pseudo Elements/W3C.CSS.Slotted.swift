public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct Slotted: PseudoElement {

        public let selector: String?

        public init(_ selector: String? = nil) {
            self.selector = selector
        }
    }
}

extension W3C.CSS.Slotted {
    @inlinable public static var name: String { "slotted" }
}

extension W3C.CSS.Slotted: CustomStringConvertible {

    public var description: String {
        guard let selector else {
            return Self.prefix + Self.name
        }
        return Self.prefix + "slotted(\(selector))"
    }
}
