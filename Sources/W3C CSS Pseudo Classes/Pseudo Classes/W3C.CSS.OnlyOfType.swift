public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct OnlyOfType: PseudoClass {
        public init() {}
    }
}

extension W3C.CSS.OnlyOfType {
    public var description: String { ":only-of-type" }
}
