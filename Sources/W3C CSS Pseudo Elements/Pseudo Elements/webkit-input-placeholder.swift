public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct WebkitInputPlaceholder: PseudoElement {
        public init() {}
    }
}

extension W3C.CSS.WebkitInputPlaceholder {
    @inlinable public static var name: String { "-webkit-input-placeholder" }
}
