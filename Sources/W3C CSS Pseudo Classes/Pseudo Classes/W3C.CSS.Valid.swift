public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct Valid: PseudoClass {
        public init() {}
    }
}

extension W3C.CSS.Valid {
    public var description: String { ":valid" }
}
