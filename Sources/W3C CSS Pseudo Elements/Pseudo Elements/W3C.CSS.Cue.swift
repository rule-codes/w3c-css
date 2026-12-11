public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct Cue: PseudoElement {

        public let selector: String?

        public init(_ selector: String? = nil) {
            self.selector = selector
        }
    }
}

extension W3C.CSS.Cue {
    @inlinable public static var name: String { "cue" }
}

extension W3C.CSS.Cue: CustomStringConvertible {

    public var description: String {
        guard let selector else {
            return Self.prefix + Self.name
        }
        return Self.prefix + "cue(\(selector))"
    }
}
