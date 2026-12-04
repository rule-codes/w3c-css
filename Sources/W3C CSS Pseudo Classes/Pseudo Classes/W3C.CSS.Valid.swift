public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct Valid: CSSPseudoClass {
        public init() {}
    }
}

extension W3C.CSS.Valid {
    public var description: String { ":valid" }
}
