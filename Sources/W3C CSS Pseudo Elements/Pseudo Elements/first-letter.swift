public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct FirstLetter: PseudoElement {
        public init() {}
    }
}

extension W3C.CSS.FirstLetter {
    @inlinable public static var name: String { "first-letter" }
}
