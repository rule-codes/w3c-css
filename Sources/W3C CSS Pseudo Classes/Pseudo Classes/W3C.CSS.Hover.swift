public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct Hover: CSSPseudoClass {
        public init() {}
    }
}

extension W3C.CSS.Hover {
    public var description: String { ":hover" }
}
