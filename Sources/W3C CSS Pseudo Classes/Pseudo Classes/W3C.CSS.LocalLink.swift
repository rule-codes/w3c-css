public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct LocalLink: PseudoClass {
        public init() {}
    }
}

extension W3C.CSS.LocalLink {
    public var description: String { ":local-link" }
}
