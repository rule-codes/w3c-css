public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct After: CSSPseudoElement {
        public init() {}
    }
}

extension W3C.CSS.After {
    @inlinable public static var name: String { "after" }
}
