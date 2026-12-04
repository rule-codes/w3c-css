public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct Checkmark: CSSPseudoElement {
        public init() {}
    }
}

extension W3C.CSS.Checkmark {
    @inlinable public static var name: String { "checkmark" }
}
