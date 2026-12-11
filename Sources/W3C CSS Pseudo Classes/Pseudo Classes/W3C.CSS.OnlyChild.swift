public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct OnlyChild: PseudoClass {
        public init() {}
    }
}

extension W3C.CSS.OnlyChild {
    public var description: String { ":only-child" }
}
