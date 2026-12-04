public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct Backdrop: CSSPseudoElement {
        public init() {}
    }
}

extension W3C.CSS.Backdrop {
    @inlinable public static var name: String { "backdrop" }
}
