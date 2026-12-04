public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct Checked: CSSPseudoClass {
        public init() {}
    }
}

extension W3C.CSS.Checked {
    public var description: String { ":checked" }
}
