public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct GrammarError: PseudoElement {
        public init() {}
    }
}

extension W3C.CSS.GrammarError {
    @inlinable public static var name: String { "grammar-error" }
}
