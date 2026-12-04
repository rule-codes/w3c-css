public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct LocalLink: CSSPseudoClass {
        public init() {}
    }
}

extension W3C.CSS.LocalLink {
    public var description: String { ":local-link" }
}
