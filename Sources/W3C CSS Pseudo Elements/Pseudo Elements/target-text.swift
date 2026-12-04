public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct TargetText: CSSPseudoElement {
        public init() {}
    }
}

extension W3C.CSS.TargetText {
    @inlinable public static var name: String { "target-text" }
}
