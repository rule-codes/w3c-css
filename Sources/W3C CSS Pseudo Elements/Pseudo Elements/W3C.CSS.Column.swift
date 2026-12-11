public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct Column: PseudoElement {
        public init() {}
    }
}

extension W3C.CSS.Column {
    @inlinable public static var name: String { "column" }
}
