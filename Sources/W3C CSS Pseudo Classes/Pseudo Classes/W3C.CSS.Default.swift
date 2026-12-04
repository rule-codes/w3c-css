public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct Default: CSSPseudoClass {
        public init() {}
    }
}

extension W3C.CSS.Default {
    public var description: String { ":default" }
}
