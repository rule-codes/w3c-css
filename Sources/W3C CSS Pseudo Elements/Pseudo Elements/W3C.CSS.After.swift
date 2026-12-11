public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct After: PseudoElement {
        public init() {}
    }
}

extension W3C.CSS.After {
    @inlinable public static var name: String { "after" }
}
