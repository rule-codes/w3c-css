public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct Column: CSSPseudoElement {
        public init() {}
    }
}

extension W3C.CSS.Column {
    @inlinable public static var name: String { "column" }
}
