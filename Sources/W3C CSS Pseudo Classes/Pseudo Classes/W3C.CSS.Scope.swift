public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct Scope: PseudoClass {
        public init() {}
    }
}

extension W3C.CSS.Scope {
    public var description: String { ":scope" }
}
