public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct Empty: CSSPseudoClass {
        public init() {}
    }
}

extension W3C.CSS.Empty {
    public var description: String { ":empty" }
}
