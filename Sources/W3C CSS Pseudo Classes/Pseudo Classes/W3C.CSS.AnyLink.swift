public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct AnyLink: CSSPseudoClass {
        public init() {}
    }
}

extension W3C.CSS.AnyLink {
    public var description: String { ":any-link" }
}
