public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct Active: CSSPseudoClass {
        public init() {}
    }
}

extension W3C.CSS.Active {
    public var description: String { ":active" }
}
