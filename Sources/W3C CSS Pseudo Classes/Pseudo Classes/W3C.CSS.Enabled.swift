public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct Enabled: CSSPseudoClass {
        public init() {}
    }
}

extension W3C.CSS.Enabled {
    public var description: String { ":enabled" }
}
