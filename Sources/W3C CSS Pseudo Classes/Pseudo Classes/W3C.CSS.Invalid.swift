public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct Invalid: PseudoClass {
        public init() {}
    }
}

extension W3C.CSS.Invalid {
    public var description: String { ":invalid" }
}
