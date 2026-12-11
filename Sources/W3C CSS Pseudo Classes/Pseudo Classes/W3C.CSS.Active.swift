public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct Active: PseudoClass {
        public init() {}
    }
}

extension W3C.CSS.Active {
    public var description: String { ":active" }
}
