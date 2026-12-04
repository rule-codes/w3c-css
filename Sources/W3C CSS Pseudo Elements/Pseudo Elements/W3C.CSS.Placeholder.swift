public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct Placeholder: CSSPseudoElement {
        public init() {}
    }
}

extension W3C.CSS.Placeholder {
    @inlinable public static var name: String { "placeholder" }
}
