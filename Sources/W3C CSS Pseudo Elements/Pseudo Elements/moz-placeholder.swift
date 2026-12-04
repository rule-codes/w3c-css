public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct MozPlaceholder: PseudoElement {
        public init() {}
    }
}

extension W3C.CSS.MozPlaceholder {
    @inlinable public static var name: String { "-moz-placeholder" }
}
