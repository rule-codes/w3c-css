public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct OnlyChild: CSSPseudoClass {
        public init() {}
    }
}

extension W3C.CSS.OnlyChild {
    public var description: String { ":only-child" }
}
