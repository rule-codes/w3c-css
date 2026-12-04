public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct FirstChild: CSSPseudoClass {
        public init() {}
    }
}

extension W3C.CSS.FirstChild {
    public var description: String { ":first-child" }
}
