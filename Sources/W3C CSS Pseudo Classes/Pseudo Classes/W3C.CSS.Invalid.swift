public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct Invalid: CSSPseudoClass {
        public init() {}
    }
}

extension W3C.CSS.Invalid {
    public var description: String { ":invalid" }
}
