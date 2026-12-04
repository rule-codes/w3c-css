public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct Required: CSSPseudoClass {
        public init() {}
    }
}

extension W3C.CSS.Required {
    public var description: String { ":required" }
}
