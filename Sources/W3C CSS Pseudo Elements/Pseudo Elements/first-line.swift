public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct FirstLine: CSSPseudoElement {
        public init() {}
    }
}

extension W3C.CSS.FirstLine {
    @inlinable public static var name: String { "first-line" }
}
