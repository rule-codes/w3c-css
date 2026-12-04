public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct Visited: CSSPseudoClass {
        public init() {}
    }
}

extension W3C.CSS.Visited {
    public var description: String { ":visited" }
}
