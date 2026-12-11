public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct Checkmark: PseudoElement {
        public init() {}
    }
}

extension W3C.CSS.Checkmark {
    @inlinable public static var name: String { "checkmark" }
}
