public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct Optional: PseudoClass {
        public init() {}
    }
}

extension W3C.CSS.Optional {
    public var description: String { ":optional" }
}
