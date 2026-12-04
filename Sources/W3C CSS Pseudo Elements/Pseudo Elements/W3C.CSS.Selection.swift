public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct Selection: CSSPseudoElement {
        public init() {}
    }
}

extension W3C.CSS.Selection {
    @inlinable public static var name: String { "selection" }
}
