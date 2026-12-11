public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct LastOfType: PseudoClass {
        public init() {}
    }
}

extension W3C.CSS.LastOfType {
    public var description: String { ":last-of-type" }
}
