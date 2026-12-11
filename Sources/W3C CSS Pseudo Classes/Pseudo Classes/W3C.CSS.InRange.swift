public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct InRange: PseudoClass {
        public init() {}
    }
}

extension W3C.CSS.InRange {
    public var description: String { ":in-range" }
}
