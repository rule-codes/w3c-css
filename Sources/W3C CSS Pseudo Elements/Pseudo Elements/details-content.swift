public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct DetailsContent: PseudoElement {
        public init() {}
    }
}

extension W3C.CSS.DetailsContent {
    @inlinable public static var name: String { "details-content" }
}
