public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct LastChild: CSSPseudoClass {
        public init() {}
    }
}

extension W3C.CSS.LastChild {
    public var description: String { ":last-child" }
}
