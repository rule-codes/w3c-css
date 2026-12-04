public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct FirstLetter: CSSPseudoElement {
        public init() {}
    }
}

extension W3C.CSS.FirstLetter {
    @inlinable public static var name: String { "first-letter" }
}
