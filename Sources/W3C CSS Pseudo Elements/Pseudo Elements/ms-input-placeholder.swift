public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct MsInputPlaceholder: CSSPseudoElement {
        public init() {}
    }
}

extension W3C.CSS.MsInputPlaceholder {
    @inlinable public static var name: String { "-ms-input-placeholder" }
}
