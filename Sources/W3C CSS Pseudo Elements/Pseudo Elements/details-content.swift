public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct DetailsContent: PseudoElement {
        public init() {}
    }
}

extension W3C.CSS.DetailsContent {
    @inlinable public static var name: String { "details-content" }
}
