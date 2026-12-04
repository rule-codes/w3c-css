public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct Indeterminate: PseudoClass {
        public init() {}
    }
}

extension W3C.CSS.Indeterminate {
    public var description: String { ":indeterminate" }
}
