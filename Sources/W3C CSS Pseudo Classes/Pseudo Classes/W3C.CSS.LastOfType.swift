public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct LastOfType: CSSPseudoClass {
        public init() {}
    }
}

extension W3C.CSS.LastOfType {
    public var description: String { ":last-of-type" }
}
