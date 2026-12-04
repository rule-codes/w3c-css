public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct ReadWrite: CSSPseudoClass {
        public init() {}
    }
}

extension W3C.CSS.ReadWrite {
    public var description: String { ":read-write" }
}
