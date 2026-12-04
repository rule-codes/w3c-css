public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct Scope: CSSPseudoClass {
        public init() {}
    }
}

extension W3C.CSS.Scope {
    public var description: String { ":scope" }
}
