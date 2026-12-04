public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct ReadOnly: CSSPseudoClass {
        public init() {}
    }
}

extension W3C.CSS.ReadOnly {
    public var description: String { ":read-only" }
}
