public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct Target: CSSPseudoClass {
        public init() {}
    }
}

extension W3C.CSS.Target {
    public var description: String { ":target" }
}
