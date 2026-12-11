public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct FirstChild: PseudoClass {
        public init() {}
    }
}

extension W3C.CSS.FirstChild {
    public var description: String { ":first-child" }
}
