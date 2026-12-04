public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct WebkitInputPlaceholder: CSSPseudoElement {
        public init() {}
    }
}

extension W3C.CSS.WebkitInputPlaceholder {
    @inlinable public static var name: String { "-webkit-input-placeholder" }
}
