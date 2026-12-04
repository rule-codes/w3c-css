public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct Optional: CSSPseudoClass {
        public init() {}
    }
}

extension W3C.CSS.Optional {
    public var description: String { ":optional" }
}
