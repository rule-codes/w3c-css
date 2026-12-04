public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct FirstOfType: CSSPseudoClass {
        public init() {}
    }
}

extension W3C.CSS.FirstOfType {
    public var description: String { ":first-of-type" }
}
