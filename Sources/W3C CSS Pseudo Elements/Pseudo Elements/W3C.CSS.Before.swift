public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct Before: PseudoElement {
        public init() {}
    }
}

extension W3C.CSS.Before {
    @inlinable public static var name: String { "before" }
}
