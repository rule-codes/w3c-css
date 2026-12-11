public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct SpellingError: PseudoElement {
        public init() {}
    }
}

extension W3C.CSS.SpellingError {
    @inlinable public static var name: String { "spelling-error" }
}
