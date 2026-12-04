public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct SpellingError: CSSPseudoElement {
        public init() {}
    }
}

extension W3C.CSS.SpellingError {
    @inlinable public static var name: String { "spelling-error" }
}
