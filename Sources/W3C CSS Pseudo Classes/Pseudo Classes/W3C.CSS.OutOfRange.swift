public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct OutOfRange: CSSPseudoClass {
        public init() {}
    }
}

extension W3C.CSS.OutOfRange {
    public var description: String { ":out-of-range" }
}
