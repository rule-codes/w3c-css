public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct Placeholder: PseudoElement {
        public init() {}
    }
}

extension W3C.CSS.Placeholder {
    @inlinable public static var name: String { "placeholder" }
}
