public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public protocol PseudoElement: Sendable, Hashable, CustomStringConvertible {
        static var name: String { get }
    }
}

extension W3C.CSS.PseudoElement {
    @inlinable package static var prefix: String { "::" }
    public var description: String { Self.prefix + Self.name }
}
