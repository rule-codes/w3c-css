public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct Link: PseudoClass {
        public init() {}
    }
}

extension W3C.CSS.Link {
    public var description: String { ":link" }
}
