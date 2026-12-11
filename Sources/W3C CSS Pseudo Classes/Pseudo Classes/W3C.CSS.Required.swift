public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct Required: PseudoClass {
        public init() {}
    }
}

extension W3C.CSS.Required {
    public var description: String { ":required" }
}
