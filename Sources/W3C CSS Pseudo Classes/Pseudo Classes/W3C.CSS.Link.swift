public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct Link: PseudoClass {
        public init() {}
    }
}

extension W3C.CSS.Link {
    public var description: String { ":link" }
}
