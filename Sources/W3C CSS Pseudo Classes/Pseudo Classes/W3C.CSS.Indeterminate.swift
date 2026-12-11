public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct Indeterminate: PseudoClass {
        public init() {}
    }
}

extension W3C.CSS.Indeterminate {
    public var description: String { ":indeterminate" }
}
