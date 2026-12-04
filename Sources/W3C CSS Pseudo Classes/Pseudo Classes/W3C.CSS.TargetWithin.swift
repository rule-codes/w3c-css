public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct TargetWithin: CSSPseudoClass {
        public init() {}
    }
}

extension W3C.CSS.TargetWithin {
    public var description: String { ":target-within" }
}
