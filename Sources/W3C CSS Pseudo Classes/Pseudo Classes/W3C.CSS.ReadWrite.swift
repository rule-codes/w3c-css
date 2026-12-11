public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct ReadWrite: PseudoClass {
        public init() {}
    }
}

extension W3C.CSS.ReadWrite {
    public var description: String { ":read-write" }
}
