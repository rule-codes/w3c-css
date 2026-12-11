public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct Backdrop: PseudoElement {
        public init() {}
    }
}

extension W3C.CSS.Backdrop {
    @inlinable public static var name: String { "backdrop" }
}
