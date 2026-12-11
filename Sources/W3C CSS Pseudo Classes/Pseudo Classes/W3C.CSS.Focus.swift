public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct Focus: PseudoClass {
        public init() {}
    }
}

extension W3C.CSS.Focus {
    public var description: String { ":focus" }
}
