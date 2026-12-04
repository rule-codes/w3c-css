public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct Focus: CSSPseudoClass {
        public init() {}
    }
}

extension W3C.CSS.Focus {
    public var description: String { ":focus" }
}
