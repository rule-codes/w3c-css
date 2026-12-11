public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct LastChild: PseudoClass {
        public init() {}
    }
}

extension W3C.CSS.LastChild {
    public var description: String { ":last-child" }
}
