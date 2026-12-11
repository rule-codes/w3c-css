public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct FirstLine: PseudoElement {
        public init() {}
    }
}

extension W3C.CSS.FirstLine {
    @inlinable public static var name: String { "first-line" }
}
