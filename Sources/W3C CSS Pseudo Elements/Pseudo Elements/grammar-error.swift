public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct GrammarError: CSSPseudoElement {
        public init() {}
    }
}

extension W3C.CSS.GrammarError {
    @inlinable public static var name: String { "grammar-error" }
}
