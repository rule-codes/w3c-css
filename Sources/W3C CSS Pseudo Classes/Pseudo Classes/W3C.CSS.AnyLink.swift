public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct AnyLink: PseudoClass {
        public init() {}
    }
}

extension W3C.CSS.AnyLink {
    public var description: String { ":any-link" }
}
