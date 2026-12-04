public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct InRange: CSSPseudoClass {
        public init() {}
    }
}

extension W3C.CSS.InRange {
    public var description: String { ":in-range" }
}
