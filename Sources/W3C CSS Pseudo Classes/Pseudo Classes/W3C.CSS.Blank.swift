public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct Blank: PseudoClass {
        public init() {}
    }
}

extension W3C.CSS.Blank {
    public var description: String { ":blank" }
}
