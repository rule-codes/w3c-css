public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct Disabled: PseudoClass {
        public init() {}
    }
}

extension W3C.CSS.Disabled {
    public var description: String { ":disabled" }
}
