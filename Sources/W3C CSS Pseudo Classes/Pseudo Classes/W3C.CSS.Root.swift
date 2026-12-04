public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct Root: PseudoClass {
        public init() {}
    }
}

extension W3C.CSS.Root {
    public var description: String { ":root" }
}
